using Test
using MIPStarLambda
using Random
Base.Experimental.@optlevel 0

# TB7b (DESIGN 12.5 "TB7b"; brief 102, session 10): the TB7 construction under TB7B_TOY_POLICY, i.e. with the
# TB6b-M Pauli tuple (q_I, m_I, d_I) = (8, 2, 1): M_I = 4, Q_I = M_I log2 q_I = 12 >= s_0(N) = 9. The F_2^Q wire
# embedding (gt-08-introspection.tex:L524-L530) therefore HOLDS for the nine-bit input space, and the typed
# introspection decider dispatches its tests on every oriented pair of G^intro INSIDE the composed Compress --
# the regime TB7 cannot reach (Q_I = 2 < 9: zero dispatch, verdicts/tb7-r1.md T7-6). Honest transcripts come from
# the exact stabilizer simulation of DESIGN 11.5 against the input verifier's copy decider (a = x, b = y).
# Ungated: no calibrated K yet (a critic sets K from a quiet measurement; brief 80 D2).
const TB7B_TARGET = get(ENV, "TB7B_TARGET", "all")
include(joinpath(@__DIR__, "calibration.jl"))
tb7b_runs(name) = TB7B_TARGET == "all" || TB7B_TARGET == name
const M7B = MIPStarLambda
const TB7B_CACHE = Dict{Symbol,Any}()
const TB7B_LAMBDA = 32768
const TB7B_ELL = 9
const TB7B_TUPLE = M7B.PauliTuple(8, 2, 1)
tb7b_V() = get!(TB7B_CACHE, :input) do
    tb7_input_verifier()
end
tb7b_C() = get!(TB7B_CACHE, :compressed) do
    compress(tb7b_V(), TB7B_LAMBDA; policy=TB7B_TOY_POLICY, tracer_index=2, seeds=4)
end
tb7b_v1() = tb7b_C().certificate.facts.skeleton.input.input.input          # the Introspect stage output V1
tb7b_body() = tb7b_v1().payload.decider.term[4][3]                          # the typed introspection decider body inside Compress
tb7b_nodes(node, rule::Symbol) = [x for x in M7B._nodes(node) if x.rule == rule]
tb7b_predicates() = only(x for x in tb7b_nodes(tb7b_C().certificate, :toy_override)
                          if haskey(x.facts, :predicates) && length(x.facts.predicates) == 13).facts.predicates
tb7b_bits(v) = Bool[x == one(GF2) for x in v]
# The honest instance (DESIGN 11.5) on the EMBEDDED detyped decider: the typed body is asserted equal to the
# embedded one below, so a typed decision on `inst` is a decision of the decider inside Compress.
function tb7b_instance()
    get!(TB7B_CACHE, :instance) do
        V = tb7b_V()
        hat = M7B.intro_sampler(TB7B_LAMBDA, TB7B_ELL; tuple=TB7B_TUPLE, tracer_index=2, seeds=0).hat.term
        typed = M7B.typed_intro_decider(V, TB7B_LAMBDA, TB7B_ELL; tuple=TB7B_TUPLE, fixed_width=true).term
        embedded = tb7b_v1().payload
        M7B.IntroInstance(hat, embedded.sampler, typed, embedded.decider, V.sampler, V.decider, 2, 4, TB7B_LAMBDA, TB7B_ELL,
                          M7B.PauliParams(TB7B_TUPLE), M7B.pauli_Q(TB7B_TUPLE), Dimension(V.sampler, 4), (role, y) -> Vector{Bool}(y))
    end
end
tb7b_edges() = M7B.intro_typing(TB7B_ELL).edges
const TB7B_STARTED = time()

@testset "TB7b: Compress with a dispatching introspection decider" begin

if tb7b_runs("tb7b_compress")
    @testset "TB7b (a) the composed Compress at (8,2,1): Q_I = 12 >= s_0 = 9, every oriented pair dispatches" begin
        C = tb7b_C()
        sk = C.certificate.facts.skeleton
        @test M7B.pauli_Q(TB7B_TUPLE) == 12 && Dimension(tb7b_V().sampler, 4) == 9
        # (3m+3) log2 q + 4(32 + 2 ell) = 27 + 200 = 227 (TB7: 6 + 200 = 206); AR adds 38*11 + 216 = 634; anchored
        # 869 = 861 + 8 and the two-fold repetition 1738 (TB7: 206 -> 840 -> 848 -> 1696).
        @test Dimension(tb7b_v1().payload.sampler, 2) == 227
        @test Dimension(sk.input.input.payload.sampler, 2) == 861
        @test Dimension(sk.input.payload.sampler, 2) == 1738
        @test Dimension(C.term.sampler, 2) == 1738
        p = tb7b_predicates()
        @test [x.status for x in p] == [:PASS, :PASS, :PASS, :FAIL, :PASS, :PASS,
                                         :NOT_EVALUABLE, :FAIL, :FAIL, :NOT_EXECUTED,
                                         :PASS, :FAIL, :PASS]
        @test p[3].owner === nothing && p[5].owner === nothing            # TB7: both "Q_I<s_0"
        @test occursin("12>=9", p[3].name)
        @test occursin("introspection predicate dispatches at TB7 = 164 of 164 oriented pairs (86 of 86 Pauli pairs)", p[5].detail)
        @test occursin("dispatch counts record reached predicates, not acceptance or soundness", p[5].detail)
        census = M7B.intro_dispatch_census(tb7b_body(), 2)
        @test (census.dispatched, census.pairs, census.pauli_dispatched, census.pauli_pairs) == (164, 164, 86, 86)
        # Same tree shape as TB7; the one designed CHECKED refusal (six premises undischarged, not eight).
        ns = M7B._nodes(C.certificate)
        @test length(ns) == 317 && [count(n -> n.grade == g, ns) for g in instances(Grade)] == [34, 133, 70, 62, 18]
        failing = [n.rule for n in ns if n.grade == CHECKED && !passed(verify_local(n, C.term))]
        @test failing == [:ToyContractAudit]
        audit = only(tb7b_nodes(C.certificate, :ToyContractAudit))
        @test length(audit.facts.failed) == 6 && !any(occursin("intro embedding", f) for f in audit.facts.failed)
        println("TB7b PREDICATES\n", predicate_report_text(p))
        println("TB7b WALLS ", C.certificate.facts.walls)
    end
end

if tb7b_runs("tb7b_honest")
    @testset "TB7b (b) honest stabilizer transcripts accept on all 164 oriented pairs, typed and detyped, inside Compress" begin
        inst = tb7b_instance()
        @test inst.typed_decider.term[3] == tb7b_body()                    # the standalone typed body IS the embedded one
        edges = tb7b_edges()
        @test length(edges) == 164
        zero_hat = fill(GF2(0), Dimension(inst.hat, 2))
        rng = MersenneTwister(0x7B7B)
        fired_hist = Dict{Symbol,Int}()
        typed_ok = 0
        detyped_ok = 0
        for edge in edges
            t = M7B.honest_transcript(inst, edge, zero_hat, M7B.seeded_chooser(rng))
            bit, _, fired = M7B.typed_decision(inst, t)
            for f in fired
                fired_hist[f] = get(fired_hist, f, 0) + 1
            end
            typed_ok += bit
            detyped_ok += M7B.detyped_decision(inst, t)
        end
        @test typed_ok == 164 && detyped_ok == 164
        # Every test family of fig:intro-decider fires somewhere; the Pauli decider on all 86 Pauli pairs.
        @test fired_hist == Dict(:pauli => 86, :consistency => 50, :hiding_same => 32, :game => 2, :hiding_read => 4,
                                 :hiding_intro => 4, :hiding_pauli => 4, :sampling_intro => 4, :sampling_pauli => 4)
        @test !haskey(fired_hist, :membership)
        seeded = MersenneTwister(0x7B7C)
        accepted = 0
        for _ in 1:128
            edge = rand(seeded, edges)
            z = GF2[GF2(rand(seeded, 0:1)) for _ in 1:length(zero_hat)]
            t = M7B.honest_transcript(inst, edge, z, M7B.seeded_chooser(seeded))
            accepted += M7B.typed_decision(inst, t)[1] && M7B.detyped_decision(inst, t)
        end
        @test accepted == 128
        println("TB7b HONEST fired histogram ", fired_hist, "; seeded 128/128")
    end
end

if tb7b_runs("tb7b_corrupt")
    @testset "TB7b (c) one flipped answer bit is caught by the dispatched tests, or falls where no applicable guard reads it" begin
        inst = tb7b_instance()
        edges = tb7b_edges()
        zero_hat = fill(GF2(0), Dimension(inst.hat, 2))
        rng = MersenneTwister(0x7B7D)
        # At the zero seed gamma_pauli = 0, so the Magic-Square guards 7-8 (Constraint/Variable, PointW/Variable) are
        # inapplicable; the Pair guards 5-6, hiding_pauli and the Hide_1/Hide_2 register comparison do not read bit 1
        # of the second answer. Those pairs may accept the flip; every other pair must reject it.
        family(e) = any(startswith(l, "Constraint") || startswith(l, "Variable") for l in e) ||
                    any(startswith(l, "Pair") for l in e) ||
                    (any(startswith(l, "Hide_1") for l in e) && any(l == "Pauli_X" || startswith(l, "Hide_2") for l in e))
        rejected = 0
        accepted_outside_family = Any[]
        pauli_edges_rejected = true
        selfloops_rejected = true
        for edge in edges
            t = M7B.honest_transcript(inst, edge, zero_hat, M7B.seeded_chooser(rng))
            isempty(t.aB) && continue
            bad = copy(t.aB)
            bad[1] = !bad[1]
            bit, _, fired = M7B.typed_decision(inst, (; t.edge, t.xA, t.xB, t.aA, aB=bad))
            if bit
                family(edge) || push!(accepted_outside_family, (edge, fired))
                all(M7B.is_pauli_label, edge) && !family(edge) && (pauli_edges_rejected = false)
                edge[1] == edge[2] && (selfloops_rejected = false)
            else
                rejected += 1
            end
        end
        @test isempty(accepted_outside_family)
        @test pauli_edges_rejected && selfloops_rejected
        @test rejected >= 100
        println("MUTATION_EXPECTED_RULE tb7b_corrupt rejected=", rejected, "/164 pauli_edges_rejected=", pauli_edges_rejected,
                " selfloops_rejected=", selfloops_rejected, " outside_family=", length(accepted_outside_family))
    end
end

end
println("TB7b wall seconds = ", round(time() - TB7B_STARTED; digits=3), " (ungated)")
