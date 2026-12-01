load_started = time()
using Test
using MIPStarLambda
load_elapsed = time() - load_started
# Warm load only. The COLD image build, which executes src/precompile.jl's
# TB0 workload, is timed by `tools/cold_precompile.sh` (scratch depot).
println("MIPStarLambda load/precompile seconds = ", round(load_elapsed; digits=3),
        " (ungated; cold image build: tools/cold_precompile.sh)")

# Timings are reported, never asserted (CLAUDE.md rule 4): every rung's wall is
# printed below and nothing decides pass or fail on it. The former TB0 60 s wall
# and calibrated-ratio gate (test/calibration.jl) were removed on 2026-12-01.
started = time()
@testset verbose=true "MIPStarLambda" begin
    include("tb0_core.jl")
    println("TB0 test-body wall seconds = ", round(time() - started; digits=3), " (reported, not asserted; design target 60)")
    include("tb1_ld_sampler.jl")
    include("tb2_answer_reduce.jl")
    include("tb3_frontend.jl")
    tb4_started = time()
    include("tb4_compress_ir.jl")
    println("TB4 include wall seconds = ", round(time() - tb4_started; digits=3), " (reported, not asserted)")
    tb5_started = time()
    include("tb5_repeat.jl")
    println("TB5 test-body wall seconds = ", round(time() - tb5_started; digits=3), " (reported, not asserted)")
    tb6_started = time()
    include("tb6a_audit.jl")
    include("tb6b_introspect.jl")
    println("TB6 test-body wall seconds = ", round(time() - tb6_started; digits=3), " (reported, not asserted)")
    tb7_started = time()
    include("tb7_compress.jl")
    println("TB7 test-body wall seconds = ", round(time() - tb7_started; digits=3), " (reported, not asserted)")
    tb7b_started = time()
    include("tb7b_live_dispatch.jl")
    println("TB7b test-body wall seconds = ", round(time() - tb7b_started; digits=3), " (reported, not asserted)")
end
