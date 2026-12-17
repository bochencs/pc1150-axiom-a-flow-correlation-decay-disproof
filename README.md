# PC-1150: Counterexample to Open-Dense Exponential Decay of Correlations for $C^r$ Axiom A Flows at $r = 3/2$

Complete mathematical disproof, exact rational/symbolic verification script, and Lean 4.35.0 companion formalization for **PC-1150** (*Generic exponential decay of correlations for uniformly hyperbolic Axiom A flows*, settling the unrestricted $r > 1$ formulation of Dolgopyat's Conjecture 1 in the negative at $r = 3/2$).

## Main Result

**No** for the unrestricted regularity range $r > 1$ stated in `PC-1150`. Specifically, on a closed smooth three-manifold $M$ (the mapping torus of an explicit smooth diffeomorphism of $S^2$) at $r = 3/2$ ($C^{3/2} = C^{1, 1/2}$), there exists a nonempty open subset $\mathcal U$ of Axiom A vector fields (both in the full $C^{1, 1/2}$ Banach norm and in the relative topology on the $C^{1, 1/2}$-closure of $C^\infty$ vector fields) containing a **dense** subset of vector fields for which the unique nontrivial saddle hyperbolic basic set fails even weak mixing — and hence fails exponential decay of correlations for Lipschitz ($\alpha = 1$) observables — with respect to the Gibbs equilibrium measure of the zero potential (`PROOF.md` §§1–6).

Because any proposed open and dense subset of Axiom A $C^{3/2}$ vector fields must intersect $\mathcal U$ in a nonempty open set, it necessarily contains one of these dense non-mixing flows. (The separate problem restricted to $r \ge 2$, where Field–Melbourne–Török 2007 proved open-dense rapid mixing, or restricted solely to attractors, has a different answer.)

## Proof Architecture (`PROOF.md` §§1–6)

1. **Open Axiom A suspension family with a thin saddle horseshoe (§1)**: Constructs a smooth diffeomorphism of $S^2$ whose nonwandering set consists of one attracting fixed point, one repelling fixed point, and an isolated full two-shift saddle horseshoe with contraction/expansion scale $B > 1$ ($\lambda = B^{1023}$, separation $\Lambda = B^{1025}$). Suspending over $S^1$ yields a nonempty $C^{1, 1/2}$-open set $\mathcal U$ of fixed-point-free Axiom A vector fields.
2. **Trajectory-integral regularization in the full $C^{1, 1/2}$ Banach norm (§2)**: Because $C^\infty$ fields are not dense in the full Hölder space $C^{1, 1/2}$, an arbitrary $X \in \mathcal U$ cannot simply be smoothed in norm. Instead, adding a $C^{1, 1}$-in-phase multi-scale velocity perturbation (which is $O_X(\epsilon)$ in the full joint $C^{1, 1/2}(M)$ norm) averages spatial roughness along return trajectories via conditional total-variation bounds and Azuma–Hoeffding concentration, producing an arbitrarily close field in $\mathcal U$ whose Poincaré return map and return time belong to $C^{1, b}$ with $b = 65/128 > 1/2$ (`Suspension.interpolate`, gain exponent $15/512 > 0$). (Section 7 also gives the simpler smooth-approximant proof for the separable closure of $C^\infty$ in $C^{1, 1/2}$.)
3. **Centered roof interactions, summable $C^{1, 1/2}$ extensions, and lattice-roof non-mixing (§§3–6)**: The $+1/128$ regularity gain yields mixed roof-difference decay $\sum C(n+1)\theta^{(1+b)n/2}$ (`split_estimate`, `mixed_decay`). Shifting each pair interaction $D_{i,j}$ to its interval midpoint modulo a continuous coboundary (`reconstruction`, `move_term`, `center_series`) halves the cylinder depth to $l = \lceil n/2\rceil$, so mollified extensions onto separated cylinder neighborhoods converge geometrically with ratio $B^{1025(3/2) - 1023(193/128)} = B^{-639/128} < 1$ in the full $C^{1, 1/2}$ norm (`extension_series`). Subtracting a high truncation tail via a phase-localized time change and rounding the finite remaining table to rationals produces a roof cohomologous to $(1/p)\mathbb Z$, yielding a nontrivial circle eigenfunction and a fixed real Lipschitz observable whose autocorrelation under the zero-potential Gibbs equilibrium measure remains $> 0.39$ along $t = j/p \to \infty$.

## Repository Contents & Verification Scope

- [`PROOF.md`](PROOF.md): Complete self-contained mathematical proof (§§1–7).
- [`PC1150.lean`](PC1150.lean): Auxiliary Lean 4.35.0 / Mathlib formalization of 8 supporting quantitative and series lemmas (`split_estimate`, `reconstruction`, `interpolate`, `mixed_decay`, `extension_series`, `holder_sum`, `move_term`, `center_series`), verified with `-DwarningAsError=true` and standard axioms `[propext, Classical.choice, Quot.sound]` only.
- [`verify_pc1150.py`](verify_pc1150.py): Pure Python standard-library exact rational verifier checking the dyadic interpolation and extension exponents, the signed centering transfer identity across 682 binary words with independent symbolic roof coefficients, and an explicit 16-edge rational clock-eigenfunction suspension model.
- [`check_lean.sh`](check_lean.sh), [`lakefile.toml`](lakefile.toml), [`lean-toolchain`](lean-toolchain), [`lake-manifest.json`](lake-manifest.json): Portable Lean 4.35.0 build configuration.
- [`outputs/verification_output.txt`](outputs/verification_output.txt): Recorded verification output.
- [`AI_TRAJECTORY.md`](AI_TRAJECTORY.md) & [`trace/session_trace.jsonl`](trace/session_trace.jsonl): Chronological session overview and redacted UTC event trajectory.
- [`SHA256SUMS.txt`](SHA256SUMS.txt): SHA-256 integrity manifest.

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc1150.py
shasum -a 256 -c SHA256SUMS.txt
```
