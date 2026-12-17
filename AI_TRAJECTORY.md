# AI Trajectory — PC-1150 (Disproof of Open-Dense Exponential Decay of Correlations for $C^r$ Axiom A Flows at $r = 3/2$)

Date: 2026-12-17 UTC
Model: GPT-6 series (xhigh)
Full redacted session record: [`trace/session_trace.jsonl`](trace/session_trace.jsonl) (592 chronological events from `2026-12-17T20:18:27.980Z` to `2026-12-17T20:35:26.706Z` UTC, carrying original per-event millisecond UTC wall-clock timestamps recovered from local session logs)

## Chronological Summary of Working Sessions

1. **Thin saddle-horseshoe suspension open set on a closed three-manifold and full-$C^{1, 1/2}$ trajectory-integral regularization (`Stage 1`)**:
   - Analyzed `PC-1150` (Dolgopyat's Conjecture 1 for $C^r$ Axiom A vector fields on closed manifolds of dimension $\ge 3$ with $r > 1$), identifying the open regularity gap $1 < r < 2$ ($r = 3/2$, i.e. $C^{1, 1/2}$) for non-attracting saddle basic sets above Bowen's $C^1$ counterexample and below Field–Melbourne–Török's $r \ge 2$ theorem.
   - Constructed a nonempty $C^{1, 1/2}$-open neighborhood $\mathcal U$ of Axiom A suspension vector fields on the mapping torus of a smooth diffeomorphism of $S^2$ (whose nonwandering set consists of a sink orbit, a source orbit, and a thin transitive saddle full two-shift horseshoe), and proved via multi-scale Lipschitz-derivative phase-time pulses and adapted martingale concentration (§2) that a $C^{1, 1/2}$-dense subset of $\mathcal U$ achieves $C^{1, 65/128}$ regularity of the integrated Poincaré return map and return time without requiring smooth vector fields to be dense in full $C^{1, 1/2}$.
2. **Centered roof-interaction coboundary transfer, summable $C^{1, 1/2}$ cylinder extensions, lattice-roof non-mixing, and 8-theorem Lean 4.35.0 formalization (`Stage 2`)**:
   - Proved mixed roof-difference decay $\sum C(n+1)\theta^{193 n/256}$ (§3), shifted pair interactions to interval centers modulo a continuous coboundary (§4), extended centered cylinder layers smoothly to the cross-section with geometric decay ratio $B^{-639/128} < 1$ in the full $C^{1, 1/2}$ norm and rounded the remaining finite table to a rational lattice roof (§5), producing a circle eigenfunction and explicit zero-potential Gibbs equilibrium measure whose Lipschitz autocorrelations fail to decay (§6), verified by 8 Lean 4.35.0 theorems (`PC1150.lean`) and `verify_pc1150.py`.
