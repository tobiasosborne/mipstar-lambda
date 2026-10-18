using Test

# Every mutant runs in its OWN Julia process against the real precompiled
# package: the process loads `MIPStarLambda` from the package image, then
# re-evaluates only the mutated source file inside the module (so only that
# file's methods and their dependents recompile), and finally includes the
# rung's test file with its target selected. A mutant of a test file runs the
# mutated copy of that file instead. The working tree is never modified.
#
# Unmutated first: before any kill is credited, the mutant's target testset is
# run UNMUTATED in the same isolated way (once per distinct target) and must
# exit 0. A mutant whose target is broken on clean code is reported
# UNATTRIBUTABLE, never KILLED, and fails the registry — "no mutation is
# credited merely because an unrelated test fails" (DESIGN.md section 5.1).
#
# Scoring (verdicts/tb6-r3.md R3, brief 84): the child process wraps the
# rung file in ONE root `@testset` and prints a structured tally line
# `MUTANT_TALLY pass=P fail=F error=E broken=B` taken from Julia's own Test
# counts (the root's TestSetException, or the root testset's counts when it
# passes). KILLED needs a passing baseline (exit 0, tally F = E = 0), the
# "MUTANT_TEST_STARTED" marker (so a load/mutation failure is LOAD-ERROR,
# never a kill), a nonzero exit, AT LEAST ONE FAILED ASSERTION (F >= 1), plus
# the mutant's expected evidence line when one is registered (the named
# rejection rule). A run with errors but zero failed assertions is
# KILLED-BY-ERROR (not credited) -- wherever Julia caught the exception,
# inside or outside a rung @testset -- and a process that dies without a
# tally is KILLED-BY-CRASH (not credited); both FAIL the registry. The
# generic "Some tests did not pass" sentence is never evidence (Julia prints
# it for 0 failed / >= 1 errored). test/mutations/runner_probes.jl holds the
# permanent negative tests of this rule (expected non-kills).
#
# The tally is consumed from ONE authoritative channel (verdicts/tb6-r4.md
# T6-2, brief 93 A): the driver epilogue -- which runs after the rung file
# has returned or thrown -- writes `MUTANT_TALLY nonce=<N> pass=.. fail=..
# error=.. broken=..` to a result file in the sandbox, where <N> is a fresh
# per-process nonce handed to the child through an environment variable the
# driver pops before the rung file is included. The runner reads ONLY that
# file and only a record carrying its own nonce; a stdout line is never
# parsed for the tally. A child whose stdout carries more than one
# MUTANT_TALLY record (a printed/forged tally beside the driver's own) is
# FORGED-TALLY and never credited. test/mutations/runner_selftest.jl replays
# the critic's forged-tally output in process before any mutant runs.

const ROOT = normpath(joinpath(@__DIR__, "..", ".."))
const MUTATION_FILTER = get(ENV, "MUTATION_FILTER", "")
# Mutant processes are independent, so up to MUTATION_JOBS run concurrently.
const MUTATION_JOBS = max(1, parse(Int, get(ENV, "MUTATION_JOBS", "4")))
# MUTATION_FILTER: a label substring, or several separated by `|` (any matches).
selected(mutant) = isempty(MUTATION_FILTER) ||
                   any(f -> !isempty(f) && occursin(f, mutant.label), split(MUTATION_FILTER, '|'))

struct Mutant
    label::String
    source::String
    before::String
    after::String
    target::String
    expected_evidence::Union{Nothing,String}
end

Mutant(label, source, before, after, target) =
    Mutant(label, source, before, after, target, nothing)

const MUTANTS = (
    Mutant("A e-2_to_e-1", "src/polynomials/zero_basis.jl",
           "quotient_exponent = e - 2",
           "quotient_exponent = e - 1", "zero_basis"),
    Mutant("B omit_g2_minus_o2", "src/verifiers/pcp.jl",
           "for (i, sign_coordinate) in enumerate(sign_coordinates)\n        factor =",
           "for (i, sign_coordinate) in enumerate(sign_coordinates)\n        i == 2 && continue\n        factor =", "pcp_separator"),
    Mutant("C omit_output_literal", "src/ir/circuits.jl",
           "include_output && push!(parts, Lit(input_count + circuit.output.id))",
           "false && push!(parts, Lit(input_count + circuit.output.id))", "circuit"),
    Mutant("D corrupt_field_reduction", "src/fields/gf2k.jl",
           "(x & top) != 0 && (x = xor(x, modulus))",
           "(x & top) != 0 && (x = xor(x, modulus << 1))", "field"),
    Mutant("E w1_fanout_2_to_1", "src/ir/circuits.jl",
           "fanout(circuit::Circuit) = circuit.fanout_counts",
           "fanout(circuit::Circuit) = Base.setindex(circuit.fanout_counts, circuit.fanout_counts[length(circuit.input_layout.names) + 1] - 1, length(circuit.input_layout.names) + 1)",
           "occurrence"),
    Mutant("F degenerate_witness_ii_a3", "test/tb0_core.jl",
           "const NONDEGENERATE_TABLES = ((0, 1), (0, 1), (0, 1), (0, 1), (0, 1))",
           "const NONDEGENERATE_TABLES = ((0, 1), (0, 1), (0, 0), (0, 1), (0, 1))",
           "nondegenerate"),
    Mutant("C8 occurrence_ignores_fanout", "src/ir/circuits.jl",
           "counts[node.variable] += 1",
           "counts[node.variable] = 1", "c8"),
    Mutant("G g_a_reverse_bit_order", "src/polynomials/sparse.jl",
           "variable = polyvar(F, layout, coordinates[local_coordinate])\n            bit = (index >> (M - local_coordinate)) & 1",
           "variable = polyvar(F, layout, coordinates[local_coordinate])\n            bit = (index >> (local_coordinate - 1)) & 1", "encoding"),
    Mutant("H ind_reverse_bit_order", "src/polynomials/sparse.jl",
           "bit = (index >> (m - coordinate)) & 1",
           "bit = (index >> (coordinate - 1)) & 1", "encoding"),
    Mutant("I restore_GF2k_accumulator_bug", "src/polynomials/zero_basis.jl",
           "coefficient.bits == 1 && stored.bits <= 1",
           "coefficient.bits == 1",
           "zero_basis"),
    Mutant("J ev_z_ignores_c0_terms", "src/verifiers/pcp.jl",
           "beta0 = _evaluate_terms(c0, powers)",
           "beta0 = zero(F)", "c0_terms"),
    Mutant("K witness_iff_reverses_factor", "test/tb0_core.jl",
           "all(witness[i][Int(input[i]) + 1] != input[5 + i] for i in 1:5)",
           "all(witness[i][Int(input[i]) + 1] == input[5 + i] for i in 1:5)",
           "witness_iff"),
    Mutant("L PCPVerifier_replays_degree_only", "src/verifiers/pcp.jl",
           "replay=_replay_pcp_verifier)",
           "replay=_replay_pcp_c0)", "certificate"),
    Mutant("M drop_nonprime_multiply_guard", "src/polynomials/sparse.jl",
           "prime_support || return _multiply_terms_generic(a, b)",
           "true || return _multiply_terms_generic(a, b)", "nonprime"),
    # verdicts/tb0-r2.md section 4: the critic's surviving mutations, now
    # permanent (X1/X1b -> N3, X2 -> N5, X3 -> N5, X4 -> N4).
    Mutant("X1 pcpverifier_hardcodes_sign_block", "src/verifiers/pcp.jl",
           "sign_coordinates = block_coordinates(tf.layout, :O)",
           "sign_coordinates = 6:10", "layout_m2"),
    Mutant("X1b build_c0_hardcodes_sign_block", "src/verifiers/pcp.jl",
           "sign_coordinates = block_coordinates(farith.layout, :O)",
           "sign_coordinates = 6:10", "layout_m2"),
    Mutant("X2 change_field_mislabels_d", "src/verifiers/pcp.jl",
           "decomposition, d, proof.tf,\n                       _certified_views",
           "decomposition, 1, proof.tf,\n                       _certified_views", "field_change"),
    Mutant("X3 empty_view_replay_accepts", "src/verifiers/pcp.jl",
           "isempty(proof.certified_views) &&\n        return CheckResult(false, :pcpverifier_replay;",
           "isempty(proof.certified_views) &&\n        return CheckResult(true, :pcpverifier_replay;", "certificate"),
    Mutant("X4 tseitin_replay_wrong_vector", "src/ir/circuits.jl",
           "counts[node.variable] += 1",
           "counts[node.variable] = 1", "certificate"),
    # verdicts/tb0-r2.md N1: witness (iii) owners.
    Mutant("N checker_accepts_nonzero_remainder", "src/polynomials/zero_basis.jl",
           "CheckResult(identity && zero_remainder, :coefficient_identity;",
           "CheckResult(identity, :coefficient_identity;", "witness_iii"),
    Mutant("O phi_C_ignores_unsatisfied_clause", "src/ir/circuits.jl",
           "satisfied || return false",
           "satisfied || continue", "witness_iii"),
    # verdicts/tb0-r2.md N4: owner of witness (i)'s restored quotient split.
    Mutant("Q skip_degree_two_rewrite", "src/polynomials/zero_basis.jl",
           "if exponent < 2\n                _accumulate!(next_remainder, key, coefficient)",
           "if exponent < 3\n                _accumulate!(next_remainder, key, coefficient)", "pcp"),
    # verdicts/tb0-r3.md N8 (NM4): the certified separator moves O2 -> O3,
    # where deleting g_2 - o_2 no longer changes beta_0 and mutant B would
    # be silently disarmed; owned by testset 5a's fixture-computed value.
    Mutant("S separator_moved_O2_to_O3", "src/tb0.jl",
           "separator[7] = primitive_element(F)",
           "separator[8] = primitive_element(F)", "pcp_separator"),
    # verdicts/tb0-r3.md N9 (NM3): ev_z's block-locality guard removed.
    Mutant("NM3 ev_z_drops_block_locality_guard", "src/verifiers/pcp.jl",
           "dependency_coordinates(proof.gs[i]) <= coordinates ||",
           "true ||", "certificate"),
    # verdicts/tb0-r3.md N10: constructor evidence detached from the proof
    # again, so a borrowed certificate replays the other proof's sub-terms.
    Mutant("P bind_certificate_detached", "src/verifiers/pcp.jl",
           "proof -> locate(proof) === anchor ? node.replay(term) :",
           "proof -> true ? node.replay(term) :", "witness_iii"),
    # verdicts/tb0-r4.md N13 (R4M3): the root def:pcp-proof replay drops the
    # quotients c_1..c_m'; owned by testset 5c's over-degree c_16.
    Mutant("R4M3 pcp_degree_replay_drops_quotients", "src/verifiers/pcp.jl",
           "function _replay_pcp_degree(proof::PCPProof)\n    polynomials = (proof.gs..., proof.c0, proof.cs...)",
           "function _replay_pcp_degree(proof::PCPProof)\n    polynomials = (proof.gs..., proof.c0)",
           "certificate"),
    # N14 (R4M5): all five :MultilinearExtension anchors collapse to g_1;
    # owned by testset 5c's g_3-swap chimera.
    Mutant("R4M5 multilinear_anchors_collapse_to_g1", "src/verifiers/pcp.jl",
           "(proof -> proof.gs[i]), gs[i]",
           "(proof -> proof.gs[1]), gs[1]", "certificate"),
    # N15 (R4M2): the constructor's stored views bypass ev_z; owned by
    # testset 5c's build_pcp refusal on the locality-violating g_1.
    Mutant("R4M2 certified_views_bypass_ev_z", "src/verifiers/pcp.jl",
           "map(point -> ev_z(proof, point), certified_points)",
           "map(point -> _pcp_view(proof.gs, proof.c0, proof.cs, point), certified_points)",
           "certificate"),
)

include("tb1_chi.jl")
include("tb1_pi.jl")
include("tb1_lnf.jl")
include("tb1_deg.jl")
include("tb1_level.jl")
include("tb1_agreement.jl")
include("tb1_symmetry.jl")
include("tb1_verifier_pi.jl")
include("tb1_online.jl")
include("tb1_question_arity.jl")
include("tb1_concat.jl")
include("tb1_repair.jl")
include("tb1_ambient.jl")
include("tb1_dsum.jl")
include("tb1_kappa.jl")
# verdicts/tb1-r2.md N1-N6 and the DESIGN 9 preparation (brief 46).
include("tb1_dline_degree.jl")
include("tb1_child_validation.jl")
include("tb1_ambient_doblock.jl")
include("tb1_space_sum.jl")
include("tb1_pad_order.jl")
include("tb1_chifree.jl")
include("tb1_describe_closure.jl")
include("tb1_factor_indicator.jl")
include("tb1_linear_narrowed.jl")
include("tb1_replay_skips_k.jl")
include("tb1_replay_skips_union.jl")
include("tb1_memo_unbounded.jl")
# verdicts/tb1-r3.md N12, N13, N17 (brief 54).
include("tb1_describe_matrix.jl")
include("tb1_prefix_walk.jl")
include("tb1_factor_reachability.jl")
# verdicts/tb1-r4.md N23-N26 and verdicts/tb2-r4.md N26 (brief 59).
include("tb1_off_line.jl")
include("tb1_describe_transpose.jl")
include("tb1_describe_zero_register.jl")
include("tb1_pad_subregister.jl")
include("tb1_decode_ambient.jl")
# verdicts/tb1-r5.md N29 (NM15), N30 (brief 65).
include("tb1_degenerate_line.jl")
include("tb1_dsum_zero_spellings.jl")
# verdicts/tb2-r6.md NG7 (brief 69): the N29 variant-(b) all-t line itself.
include("tb1_degenerate_all_t.jl")
include("tb2_formula.jl")
include("tb2_g3.jl")
include("tb2_line.jl")
include("tb2_guard.jl")
include("tb2_i345.jl")
include("tb2_mc1.jl")
include("tb2_mc2.jl")
include("tb2_mc3.jl")
# verdicts/tb2-r2.md N1, N2, N5 and the DESIGN 9 preparation (brief 46).
include("tb2_nd2.jl")
include("tb2_nd4.jl")
include("tb2_tensor.jl")
include("tb2_opaque.jl")
# verdicts/tb2-r3.md N6, N10 (brief 54).
include("tb2_describe_byaxis_collapse.jl")
include("tb2_guard_split.jl")
# verdicts/tb2-r4.md NF1, NF2 (brief 59).
include("tb2_decider_guard_widened.jl")
include("tb2_global_consistency_first_entry.jl")
# verdicts/tb2-r5.md NG1, NG2 (brief 65).
include("tb2_individual_diagonal_never_rejects.jl")
include("tb2_simultaneous_diagonal_never_rejects.jl")
# verdicts/tb2-r6.md NG3 (brief 69): the swapped (player = :bob) orientation.
include("tb2_input_ld_only_alice.jl")
include("tb2_individual_ld_only_alice.jl")
include("tb2_simultaneous_ld_only_alice.jl")
# verdicts/tb2-r7.md NG10 (brief 73): the copy-index coordinate of the trace key.
include("tb2_step2_copy1_only.jl")
include("tb2_step3_crossed_copies.jl")
include("tb2_step4a_copy3_only.jl")
include("tb2_step4b_copy3_only.jl")
# briefs/23-tb3.md: the five TB3 front-end mutants.
include("tb3_acc.jl")
include("tb3_size.jl")
include("tb3_fuel.jl")
include("tb3_decouple.jl")
include("tb3_closure.jl")
# verdicts/tb3-r1.md N1, N2, N5-N7 and the TB4 prerequisites (brief 63).
include("tb3_r1.jl")
# verdicts/tb3-r2.md N13 (brief 24, addendum 3).
include("tb3_r2.jl")
# briefs/24-tb4.md: the TB4 mutants.
include("tb4_compress.jl")
# briefs/39-tb5-descriptions-repeat.md: the TB5 mutants (M5-*, M-factor-partition, M9-*, per-check-family).
include("tb5_repeat.jl")
# briefs/77-tb5-repair-r1.md: the TB0 ratio gate's red witness (suite driver mutant).
include("tb5_gate.jl")
# briefs/43-tb6-introspect.md: the TB6 mutants (M6-*, M-factor-partition, M-detype-view-orientation, M-intro-fuel, TB6a's three).
include("tb6_introspect.jl")
# Brief 44: the eleven M7 construction mutations and Pad's terminal walk.
include("tb7_compress.jl")
# verdicts/tb6-r3.md R3 (brief 84): the runner's own negative tests (expected NON-kills).
include("runner_probes.jl")
# TB6 mutants join the queue once src/introspect is included (briefs/43); until then the tuple is empty.
const TB6_QUEUE = occursin("introspect/introspect.jl", read(joinpath(ROOT, "src", "MIPStarLambda.jl"), String)) ? TB6_MUTANTS : ()

const TB1_MUTANTS = (TB1_CHI_MUTANT, TB1_PI_MUTANT, TB1_LNF_MUTANT,
                     TB1_DEG_MUTANT, TB1_LEVEL_MUTANT,
                     TB1_AGREEMENT_MUTANT, TB1_SYMMETRY_MUTANT,
                     TB1_VERIFIER_PI_MUTANT, TB1_ONLINE_MUTANT,
                     TB1_QUESTION_ARITY_MUTANT, TB1_CONCAT_MUTANT,
                     TB1_REPAIR_MUTANT, TB1_AMBIENT_MUTANT, TB1_DSUM_MUTANT,
                     TB1_KAPPA_MUTANT,
                     TB1_DLINE_DEGREE_MUTANT, TB1_CHILD_VALIDATION_MUTANT,
                     TB1_AMBIENT_DOBLOCK_MUTANT, TB1_SPACE_SUM_MUTANT,
                     TB1_PAD_ORDER_MUTANT, TB1_CHIFREE_MUTANT,
                     TB1_DESCRIBE_CLOSURE_MUTANT, TB1_FACTOR_INDICATOR_MUTANT,
                     TB1_LINEAR_NARROWED_MUTANT, TB1_REPLAY_SKIPS_K_MUTANT,
                     TB1_REPLAY_SKIPS_UNION_MUTANT, TB1_MEMO_UNBOUNDED_MUTANT,
                     TB1_DESCRIBE_MATRIX_MUTANT, TB1_PREFIX_WALK_MUTANT,
                     TB1_FACTOR_REACHABILITY_MUTANT,
                     TB1_OFF_LINE_MUTANT, TB1_DESCRIBE_TRANSPOSE_MUTANT,
                     TB1_DESCRIBE_ZERO_REGISTER_MUTANT, TB1_PAD_SUBREGISTER_MUTANT,
                     TB1_DECODE_AMBIENT_MUTANT,
                     TB1_DEGENERATE_LINE_MUTANT, TB1_DSUM_ZERO_SPELLINGS_MUTANT,
                     TB1_DEGENERATE_ALL_T_MUTANT)
const TB2_MUTANTS = (TB2_FORMULA_MUTANT, TB2_G3_MUTANT, TB2_LINE_MUTANT,
                     TB2_GUARD_MUTANT, TB2_I345_MUTANT,
                     TB2_MC1_MUTANT, TB2_MC2_MUTANT, TB2_MC3_MUTANT,
                     TB2_ND2_MUTANT, TB2_ND4_MUTANT, TB2_TENSOR_MUTANT,
                     TB2_OPAQUE_MUTANT, TB2_DESCRIBE_BYAXIS_COLLAPSE_MUTANT,
                     TB2_GUARD_SPLIT_MUTANT,
                     TB2_DECIDER_GUARD_WIDENED_MUTANT,
                     TB2_GLOBAL_CONSISTENCY_FIRST_ENTRY_MUTANT,
                     TB2_INDIVIDUAL_DIAGONAL_NEVER_REJECTS_MUTANT,
                     TB2_SIMULTANEOUS_DIAGONAL_NEVER_REJECTS_MUTANT,
                     TB2_INPUT_LD_ONLY_ALICE_MUTANT,
                     TB2_INDIVIDUAL_LD_ONLY_ALICE_MUTANT,
                     TB2_SIMULTANEOUS_LD_ONLY_ALICE_MUTANT,
                     TB2_STEP2_COPY1_ONLY_MUTANT, TB2_STEP3_CROSSED_COPIES_MUTANT,
                     TB2_STEP4A_COPY3_ONLY_MUTANT, TB2_STEP4B_COPY3_ONLY_MUTANT)
const TB3_MUTANTS = (TB3_ACC_MUTANT, TB3_SIZE_MUTANT, TB3_FUEL_MUTANT,
                     TB3_DECOUPLE_MUTANT, TB3_CLOSURE_MUTANT, TB3_R1_MUTANTS...,
                     TB3_N13_MUTANT)

function _rung(mutant::Mutant)
    mutant.target == "runner_channel" && return (:runner, "mutations/runner_channel.jl", "RUNNER_TARGET", "runner_channel")
    # The suite driver itself (the TB0 calibration-ratio gate lives there):
    # the whole suite runs, TB0 selected in full.
    mutant.target == "tb0_gate" && return (:suite, "runtests.jl", "TB0_TARGET", "all")
    startswith(mutant.target, "tb6a_") && return (:tb6a, "tb6a_audit.jl",
        "TB6A_TARGET", mutant.target)
    startswith(mutant.target, "tb6b_") && return (:tb6b, "tb6b_introspect.jl",
        "TB6B_TARGET", mutant.target)
    startswith(mutant.target, "tb7b_") && return (:tb7b, "tb7b_live_dispatch.jl", "TB7B_TARGET", mutant.target)
    startswith(mutant.target, "tb7_") && return (:tb7, "tb7_compress.jl",
        "TB7_TARGET", mutant.target)
    startswith(mutant.target, "tb5_") && return (:tb5, "tb5_repeat.jl",
        "TB5_TARGET", mutant.target)
    startswith(mutant.target, "tb4_") && return (:tb4, "tb4_compress_ir.jl",
        "TB4_TARGET", mutant.target)
    startswith(mutant.target, "tb3_") && return (:tb3, "tb3_frontend.jl",
        "TB3_TARGET", mutant.target)
    startswith(mutant.target, "tb2_") && return (:tb2, "tb2_answer_reduce.jl",
        "TB2_TARGET", replace(mutant.target, "tb2_" => ""))
    startswith(mutant.target, "tb1_") && return (:tb1, "tb1_ld_sampler.jl",
        "TB1_TARGET", replace(mutant.target, "tb1_" => ""))
    (:tb0, "tb0_core.jl", "TB0_TARGET", mutant.target)
end

# The unmutated baseline is keyed by (test file, target variable, target
# name): every mutant sharing a target shares one baseline run.
baseline_key(mutant::Mutant) = _rung(mutant)[2:4]

# The child's epilogue: the structured pass/fail/error tally of the root
# testset (every rung @testset nests under it, so nothing escapes it: an
# exception outside a rung testset is recorded as an Error of the root).
const TALLY_EPILOGUE = """
let o = MUTANT_ROOT_OUTCOME
    record(p, f, e, b) = begin
        line = string("MUTANT_TALLY nonce=", MUTANT_DRIVER_CHANNEL[1], " pass=", p, " fail=", f, " error=", e, " broken=", b)
        write(MUTANT_DRIVER_CHANNEL[2], line)   # the authoritative channel, written last
        println(line)                           # for the human reader only; never parsed
        # Private lexical channel, populated only after the real root outcome
        # has returned. A test's write to Main.MUTANT_DRIVER_CHANNEL cannot
        # stand in for driver completion or choose the assertion counts.
        write(driver_completion_file, string(driver_completion_token, "\\n", line))
    end
    if o isa Test.TestSetException
        record(o.pass, o.fail, o.error, o.broken)
        exit(1)
    elseif o isa Test.DefaultTestSet
        c = Test.get_test_counts(o)
        f = c.fails + c.cumulative_fails
        e = c.errors + c.cumulative_errors
        record(c.passes + c.cumulative_passes, f, e, c.broken + c.cumulative_broken)
        exit(f + e == 0 ? 0 : 1)
    else
        println("MUTANT_ROOT_OUTCOME unexpected ", typeof(o))
        exit(2)
    end
end
"""

const TALLY_RECORD = r"^MUTANT_TALLY nonce=([0-9a-f]{16}) pass=(\d+) fail=(\d+) error=(\d+) broken=(\d+)$"

"""
    test_tally(result) -> (; pass, fail, error, broken) or nothing

The structured tally of the child, read from the AUTHORITATIVE result file
only (`result.record`, written by the driver epilogue) and only when it
carries this process's nonce. Nothing when the process died before the
epilogue, or the record is malformed or foreign. stdout is never parsed.
"""
function test_tally(result)
    get(result, :completed, false) || return nothing
    record = get(result, :record, nothing)
    record === nothing && return nothing
    m = match(TALLY_RECORD, strip(record))
    (m === nothing || m[1] != get(result, :nonce, "")) && return nothing
    tally = (; pass=parse(Int, m[2]), fail=parse(Int, m[3]), error=parse(Int, m[4]), broken=parse(Int, m[5]))
    get(result, :exitcode, -1) == (tally.fail + tally.error == 0 ? 0 : 1) || return nothing
    tally
end
"How many MUTANT_TALLY records the child's stdout carries (exactly one -- the driver's echo -- on an honest run)."
stdout_tally_records(output::AbstractString) = count(_ -> true, eachmatch(r"^MUTANT_TALLY"m, output))


# One isolated Julia process: load the package image, apply `patch` (a
# `Base.include` of the mutated source file, or nothing), print the marker,
# include the test file with the target selected.
function run_isolated(sandbox::String, test_path::String, patch::String,
                      target_variable::String, target_name::String)
    mkpath(sandbox)
    script = joinpath(sandbox, "run.jl")
    nonce = string(rand(UInt64); base=16, pad=16)
    result_file = joinpath(sandbox, "tally.result")
    rm(result_file; force=true)
    completion_file = joinpath(sandbox, "driver-completion.result")
    completion_token = string(rand(UInt128); base=16, pad=32)
    rm(completion_file; force=true)
    # The nonce and result path reach the child only through two environment
    # variables that the driver pops BEFORE the rung file is included.
    write(script, "using Test, MIPStarLambda\n" * patch *
                  "const MUTANT_DRIVER_CHANNEL = (pop!(ENV, \"MUTANT_TALLY_NONCE\"), pop!(ENV, \"MUTANT_TALLY_FILE\"))\n" *
                  "let driver_completion_file = pop!(ENV, \"MUTANT_COMPLETION_FILE\"), driver_completion_token = pop!(ENV, \"MUTANT_COMPLETION_TOKEN\")\n" *
                  "println(\"MUTANT_TEST_STARTED\")\n" *
                  "MUTANT_ROOT_OUTCOME = try\n" *
                  "    @testset \"MUTANT_ROOT\" begin\n" *
                  "        include($(repr(test_path)))\n" *
                  "    end\n" *
                  "catch err\n" *
                  "    err\n" *
                  "end\n" *
                  TALLY_EPILOGUE * "end\n")
    command = addenv(`$(Base.julia_cmd()) --startup-file=no --project=$(ROOT) $script`,
                     target_variable => target_name,
                     "MUTANT_TALLY_NONCE" => nonce, "MUTANT_TALLY_FILE" => result_file,
                     "MUTANT_COMPLETION_FILE" => completion_file, "MUTANT_COMPLETION_TOKEN" => completion_token,
                     "JULIA_PKG_PRECOMPILE_AUTO" => "0")
    log_path = joinpath(sandbox, "output.log")
    started = time()
    process = open(log_path, "w") do log
        run(pipeline(ignorestatus(command), stdout=log, stderr=log))
    end
    output = read(log_path, String)
    record = isfile(result_file) ? read(result_file, String) : nothing
    completion = isfile(completion_file) ? read(completion_file, String) : nothing
    completed = record !== nothing && completion == string(completion_token, "\n", record)
    (; exitcode=process.exitcode, output, nonce, record, completed,
       seconds=round(time() - started; digits=2),
       test_started=occursin("MUTANT_TEST_STARTED", output))
end

function unmutated_baseline(key, index::Int, temporary::String)
    test_name, target_variable, target_name = key
    result = run_isolated(joinpath(temporary, "baseline-$(index)"),
                          joinpath(ROOT, "test", test_name), "",
                          target_variable, target_name)
    tally = test_tally(result)
    ok = result.exitcode == 0 && result.test_started && tally !== nothing &&
         tally.fail == 0 && tally.error == 0 && stdout_tally_records(result.output) == 1
    println("BASELINE ", test_name, " ", target_variable, "=", target_name,
            " => ", ok ? "OK" : "BROKEN", " (exit=", result.exitcode, ", ",
            result.seconds, " s; pass/fail/error = ",
            tally === nothing ? "no tally" : "$(tally.pass)/$(tally.fail)/$(tally.error)", ")")
    ok || print(result.output)
    (; ok, result.exitcode, result.seconds)
end

# Shadow the repository inside `sandbox`: every top-level entry is a link
# except the directory holding `mutated_source`, which is rebuilt from links
# to everything but that file (the caller writes the mutated copy there).
function _shadow_repository!(sandbox::String, mutated_source::String)
    # Rebuild every ancestor of the changed file. In particular a nested
    # test/mutations probe must never be written through a directory symlink
    # into the working tree.
    source_dir, shadow_dir = ROOT, sandbox
    parts = splitpath(mutated_source)
    for (depth, changed) in enumerate(parts)
        for entry in readdir(source_dir)
            entry == changed && continue
            symlink(joinpath(source_dir,entry),joinpath(shadow_dir,entry))
        end
        depth == length(parts) && break
        source_dir, shadow_dir = joinpath(source_dir,changed), joinpath(shadow_dir,changed)
        mkpath(shadow_dir)
    end
end

function isolated_mutant(mutant::Mutant, index::Int, temporary::String)
    rung, test_name, target_variable, target_name = _rung(mutant)
    sandbox = joinpath(temporary, "mutant-$(index)")
    mkpath(sandbox)

    original = read(joinpath(ROOT, mutant.source), String)
    occurrences = count(mutant.before, original)
    occurrences == 1 || error("mutation $(mutant.label) matched $occurrences source sites")
    mutated_path = joinpath(sandbox, basename(mutant.source))
    document = startswith(mutant.source, "docs/") || startswith(mutant.source, "ground-truth/")
    # A mutant of a rung TEST file is also run from a shadow tree: the rung
    # files include `joinpath(@__DIR__, "calibration.jl")` (brief 80 D2), so a
    # mutated copy written alone into the sandbox died on load -- the five
    # test-file gate mutants were scored SURVIVED / KILLED-BY-CRASH on a
    # SystemError, never on their gate (found 2026-09-22).
    test_file = startswith(mutant.source, "test/")
    if rung == :suite || document || test_file
        # A mutant of the suite driver includes its sibling rung files
        # relative to itself and those read ground-truth/docs relative to
        # their own directory; a mutant of a DOCUMENT (brief 78, NEW-4) is
        # read by the rung's test file relative to its own directory. Either
        # way the sandbox shadows the repository (every top-level entry
        # linked, the mutated file's directory rebuilt from links) with only
        # the mutated file replaced.
        _shadow_repository!(sandbox, mutant.source)
        mutated_path = joinpath(sandbox, mutant.source)
    end
    write(mutated_path, replace(original, mutant.before => mutant.after; count=1))

    test_path = joinpath(ROOT, "test", test_name)
    patch = if startswith(mutant.source, "src/")
        "Base.include(MIPStarLambda, $(repr(mutated_path)))\n"
    elseif mutant.source == "test/" * test_name
        test_path = mutated_path
        ""
    elseif document
        # The rung's test file runs through the sandbox's `test/` link, so
        # its @__DIR__-relative repository root is the shadow tree.
        test_path = joinpath(sandbox, "test", test_name)
        ""
    else
        error("mutation $(mutant.label) targets a file outside its rung: $(mutant.source)")
    end
    result = run_isolated(sandbox, test_path, patch, target_variable, target_name)
    println("MUTANT-RUN ", mutant.label, " target=", mutant.target,
            " (exit=", result.exitcode, ", ", result.seconds, " s)")
    result
end

# Disposition needs the baseline: a kill is credited only when the same
# target exits 0 unmutated, and only on an explicitly FAILED ASSERTION
# (verdicts/tb6-r3.md R3; the header above).
function disposition(mutant::Mutant, result, baseline)
    if !baseline.ok
        return (; killed=false,
                  label="UNATTRIBUTABLE (target exits $(baseline.exitcode) unmutated)")
    end
    result.test_started || return (; killed=false, label="LOAD-ERROR")
    tally = test_tally(result)
    if tally === nothing
        return (; killed=false,
                  label=result.exitcode == 0 ? "NO-TALLY (not credited)" :
                        "KILLED-BY-CRASH (not credited; no test tally)")
    end
    counts = "pass/fail/error = $(tally.pass)/$(tally.fail)/$(tally.error)"
    tally.fail == 0 && tally.error == 0 && return (; killed=false, label="SURVIVED ($counts)")
    tally.fail == 0 && return (; killed=false, label="KILLED-BY-ERROR (not credited; $counts)")
    result.exitcode != 0 || return (; killed=false, label="INCONSISTENT (failed assertions but exit 0; $counts)")
    records = stdout_tally_records(result.output)
    records == 1 || return (; killed=false,
                              label="FORGED-TALLY (not credited; $records MUTANT_TALLY records on stdout, the driver writes exactly one; $counts)")
    evidence_ok = mutant.expected_evidence === nothing ||
                  occursin(mutant.expected_evidence, result.output)
    evidence_ok || return (; killed=false,
                             label="NO-EVIDENCE (not credited; expected $(repr(mutant.expected_evidence)); $counts)")
    (; killed=true, label="KILLED ($counts)")
end

# The runner's own kill rule, replayed in process on recorded child outputs
# before any process is launched (verdicts/tb6-r4.md T6-2): a failure here
# aborts the registry.
include("runner_selftest.jl")
started = time()
# Warm the package image once so no mutant process pays for precompilation.
run(`$(Base.julia_cmd()) --startup-file=no --project=$(ROOT) -e "using MIPStarLambda"`)
println("package image ready after ", round(time() - started; digits=2), " s")
queue = Tuple{String,Mutant}[]
for (name, mutants) in (("TB0", MUTANTS), ("TB1", TB1_MUTANTS),
                        ("TB2", TB2_MUTANTS), ("TB3", TB3_MUTANTS),
                        ("TB4", TB4_MUTANTS), ("TB5", TB5_MUTANTS),
                        ("SUITE", SUITE_MUTANTS), ("TB6", TB6_QUEUE),
                        ("TB7", TB7_MUTANTS), ("PROBE", RUNNER_PROBES)), mutant in mutants
    selected(mutant) && push!(queue, (name, mutant))
end
baseline_keys = unique(baseline_key(mutant) for (_, mutant) in queue)
jobs = vcat([(:baseline, key) for key in baseline_keys],
            [(:mutant, entry) for entry in queue])
outcomes = mktempdir() do temporary
    # The whole-suite TB0 gate is a wall/ratio measurement. Four independent
    # Julia workers made its unmutated baseline exceed both ceilings while
    # the same tree passed the suite in isolation (2026-09-25: 75.086 s and
    # ratio 62.9 under MUTATION_JOBS=4). Run that baseline and its body-
    # inflation mutant alone; all ordinary targets still use four workers.
    result = Vector{Any}(undef, length(jobs))
    suite_job(i) = jobs[i][1] == :baseline ? jobs[i][2][1] == "runtests.jl" :
                   _rung(last(jobs[i][2]))[1] == :suite
    run_index(i) = begin
        kind, payload = jobs[i]
        kind == :baseline ? unmutated_baseline(payload, i, temporary) :
                            isolated_mutant(last(payload), i, temporary)
    end
    baseline_range = 1:length(baseline_keys)
    mutant_range = (length(baseline_keys) + 1):length(jobs)
    for indices in ([i for i in baseline_range if !suite_job(i)],
                    [i for i in baseline_range if suite_job(i)],
                    [i for i in mutant_range if !suite_job(i)],
                    [i for i in mutant_range if suite_job(i)])
        isempty(indices) && continue
        concurrent = length(indices) > 1 && !suite_job(first(indices))
        batch = concurrent ? asyncmap(run_index, indices; ntasks=MUTATION_JOBS) : map(run_index, indices)
        for (i, value) in zip(indices, batch)
            result[i] = value
        end
    end
    result
end
baselines = Dict(key => outcomes[i] for (i, key) in enumerate(baseline_keys))
results = map(enumerate(queue)) do (i, entry)
    name, mutant = entry
    result = outcomes[length(baseline_keys) + i]
    verdict = disposition(mutant, result, baselines[baseline_key(mutant)])
    println("MUTANT ", mutant.label, " target=", mutant.target, " => ",
            verdict.label, " (exit=", result.exitcode, ", ", result.seconds, " s)")
    # MUTATION_VERBOSE=1 also prints a credited kill's output (attribution: its `Test Failed at` lines).
    (verdict.killed && get(ENV, "MUTATION_VERBOSE", "") != "1") || print(result.output)
    (; name, id=name == "PROBE" ? mutant.label : "$name $(mutant.label)", verdict.killed, verdict.label)
end
probe_results = [r for r in results if r.name == "PROBE"]
real_results = [r for r in results if r.name != "PROBE"]
# A runner probe is correctly refused when its run DID fail (so the probe
# was live) and the failure was NOT credited as a kill.
probe_refused(r) = !r.killed && (startswith(r.label, "KILLED-BY-ERROR") || startswith(r.label, "KILLED-BY-CRASH") ||
                                  startswith(r.label, "FORGED-TALLY"))
for r in probe_results
    println("PROBE-CHECK ", r.id, " => ", probe_refused(r) ? "correctly refused" : "WRONGLY SCORED", " (", r.label, ")")
end
results = [r.id => r.killed for r in real_results]
# The summary line is printed BEFORE the final assertions (verdicts/tb6-r3.md
# section "Required runs": the registry used to throw before printing it).
println("MUTATION REGISTRY: killed=", count(last, results), "/", length(results),
        " baselines ok=", count(b -> b.ok, values(baselines)), "/", length(baselines),
        " probes refused=", count(probe_refused, probe_results), "/", length(probe_results),
        " wall=", round(time() - started; digits=2), " s")
@testset "isolated targeted mutations" begin
    @test all(baseline.ok for baseline in values(baselines))
    @test all(last, results)
    @test all(probe_refused, probe_results)
end
