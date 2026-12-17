import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Quantitative lemmas for the low regularity suspension construction.
The differential equations, geometric construction and probability estimates
are in the accompanying mathematical proof.
-/

open Finset
noncomputable section
namespace Suspension

/-- Both components of a bounded two-sided orbit are controlled even when the
expanding coordinate must be estimated *backwards*. The forcing includes all
inhomogeneous terms after division by the chosen weight. -/
theorem split_estimate (u v : ℤ → ℝ) (θ c : ℝ)
    (hθ : 0 ≤ θ) (h : θ < 1)
    (bd : BddAbove (Set.range (fun i => max (u i) (v i))))
    (recur : ∀ i, max (u i) (v (i+1)) ≤ θ * max (u (i+1)) (v i) + c)
    (i : ℤ) :
    max (u i) (v i) ≤ c / (1 - θ) := by
  let D := sSup (Set.range (fun j => max (u j) (v j)))
  have bound (j : ℤ) : max (u j) (v j) ≤ D := le_csSup bd ⟨j, rfl⟩
  have ub (j : ℤ) := (le_max_left (u j) (v j)).trans (bound j)
  have vb (j : ℤ) := (le_max_right (u j) (v j)).trans (bound j)
  have out (j : ℤ) : max (u j) (v (j+1)) ≤ θ * D + c :=
    (recur j).trans (add_le_add_left
      (mul_le_mul_of_nonneg_left (max_le (ub (j+1)) (vb j)) hθ) c)
  have step : D ≤ θ * D + c := by
    apply csSup_le (Set.range_nonempty _)
    rintro _ ⟨j, rfl⟩
    have previous := out (j - 1)
    rw [sub_add_cancel] at previous
    exact max_le ((le_max_left _ _).trans (out j)) ((le_max_right _ _).trans previous)
  apply (bound i).trans
  apply (le_div_iff₀ (by linarith : 0 < 1 - θ)).mpr
  linarith

/-- F i j evaluates a word on the half-open interval [i,j), with fixed
background symbols elsewhere. An empty restriction has value z. -/
def interaction (F : ℕ → ℕ → ℝ) (i j : ℕ) : ℝ :=
  (F i (j+1) - F i j) - (F (i+1) (j+1) - F (i+1) j)

theorem reconstruction (F : ℕ → ℕ → ℝ) (z : ℝ)
    (empty : ∀ i j, j ≤ i → F i j = z) (n : ℕ) :
    (∑ j ∈ range n, ∑ i ∈ range (j+1), interaction F i j) = F 0 n - z := by
  have row (j : ℕ) :
      ∑ i ∈ range (j+1), interaction F i j = F 0 (j+1) - F 0 j := by
    unfold interaction
    rw [sum_range_sub' (fun i => F i (j+1) - F i j)]
    rw [empty (j+1) (j+1) le_rfl, empty (j+1) j (Nat.le_succ j)]
    ring
  simp_rw [row]
  rw [sum_range_sub (F 0), empty 0 0 le_rfl]

/-- Hölder gain for a primitive at a single dyadic scale. Both bounds
include the same (enlarged if necessary) constant. -/
theorem interpolate {h d C x : ℝ} (hh : 0 < h) (hd : 0 ≤ d) (hC : 0 ≤ C)
    (hx : 0 ≤ x)
    (ha : x ≤ C * h ^ (25/4 : ℝ)) (hb : x ≤ C * h ^ (-6 : ℝ) * d) :
    x ≤ C * h ^ (15/512 : ℝ) * d ^ (65/128 : ℝ) := by
  have ha' := Real.rpow_le_rpow hx ha (by norm_num : (0:ℝ) ≤ 63/128)
  have hb' := Real.rpow_le_rpow hx hb (by norm_num : (0:ℝ) ≤ 65/128)
  have prod := mul_le_mul ha' hb' (Real.rpow_nonneg hx _)
    (Real.rpow_nonneg (hx.trans ha) _)
  rw [← Real.rpow_add_of_nonneg hx (by norm_num) (by norm_num),
      show (63/128 : ℝ) + 65/128 = 1 by norm_num, Real.rpow_one] at prod
  apply prod.trans_eq
  rw [Real.mul_rpow hC (by positivity),
      Real.mul_rpow (show 0 ≤ C * h ^ (-6 : ℝ) by positivity) hd,
      Real.mul_rpow hC (by positivity),
      ← Real.rpow_mul hh.le, ← Real.rpow_mul hh.le]
  calc
    _ = (C ^ (63/128 : ℝ) * C ^ (65/128 : ℝ)) *
        (h ^ ((25/4 : ℝ) * (63/128)) * h ^ ((-6 : ℝ) * (65/128))) *
        d ^ (65/128 : ℝ) := by ring
    _ = _ := by
      rw [← Real.rpow_add_of_nonneg hC (by norm_num) (by norm_num),
          ← Real.rpow_add hh]
      norm_num

/-- The mixed remainder uses the smaller of the two differences linearly
and the other one to the Hölder power. -/
theorem mixed_decay {θ p q m : ℝ} (hθ : 0 < θ) (hθ' : θ ≤ 1)
    (h : 2*m ≤ p+q) :
    min (θ ^ p * (θ ^ q) ^ (65/128 : ℝ))
        (θ ^ q * (θ ^ p) ^ (65/128 : ℝ)) ≤ θ ^ ((193/128 : ℝ) * m) := by
  rw [← Real.rpow_mul hθ.le, ← Real.rpow_mul hθ.le,
      ← Real.rpow_add hθ, ← Real.rpow_add hθ]
  rcases le_total p q with hp | hp
  · exact (min_le_right _ _).trans
      (Real.rpow_le_rpow_of_exponent_ge hθ hθ' (by linarith))
  · exact (min_le_left _ _).trans
      (Real.rpow_le_rpow_of_exponent_ge hθ hθ' (by linarith))

/-- The dimensionless ratio left after paying for a centered cylinder
extension has negative exponent even at full Hölder norm. -/
theorem extension_series (B : ℝ) (hB : 1 < B) :
    Summable (fun n : ℕ => ((n:ℝ) + 1) *
      ((B ^ (-1023 : ℝ)) ^ (193/128 : ℝ) * (B ^ (1025 : ℝ)) ^ (3/2 : ℝ)) ^ n) := by
  have h : 0 < B := by linarith
  let r := (B ^ (-1023 : ℝ)) ^ (193/128 : ℝ) * (B ^ (1025 : ℝ)) ^ (3/2 : ℝ)
  have hr : r = (B ^ (639/128 : ℝ))⁻¹ := by
    unfold r
    rw [← Real.rpow_mul h.le, ← Real.rpow_mul h.le, ← Real.rpow_add h,
        ← Real.rpow_neg h.le]
    norm_num
  have pos : 0 ≤ r := by rw [hr]; positivity
  have lt : r < 1 := by
    rw [hr]
    exact inv_lt_one_of_one_lt₀ (Real.one_lt_rpow hB (by norm_num))
  have sm := summable_pow_mul_geometric_of_norm_lt_one 1
    (show ‖r‖ < 1 by rwa [Real.norm_eq_abs, abs_of_nonneg pos])
  simpa only [pow_one, add_mul, one_mul, r] using
    sm.add (summable_geometric_of_lt_one pos lt)

/-- Summing the interpolated estimates gives a uniform Hölder bound for
the series of primitive differences. This assumes only the supremum and
Lipschitz bounds at each scale and the value of the convergent series. -/
theorem holder_sum {C d y : ℝ} (hC : 0 ≤ C) (hd : 0 ≤ d)
    (f : ℕ → ℝ) (hs : HasSum f y)
    (ha : ∀ n, |f n| ≤ C * (((1/2 : ℝ)^n) ^ (25/4 : ℝ)))
    (hb : ∀ n, |f n| ≤ C * (((1/2 : ℝ)^n) ^ (-6 : ℝ)) * d) :
    |y| ≤ C * (1 - (1/2 : ℝ) ^ (15/512 : ℝ))⁻¹ * d ^ (65/128 : ℝ) := by
  have gm := hasSum_geometric_of_lt_one
    (Real.rpow_nonneg (show (0:ℝ) ≤ 1/2 by norm_num) (15/512 : ℝ))
    (Real.rpow_lt_one (by norm_num) (by norm_num) (by norm_num))
  have upper := (gm.mul_left C).mul_right (d ^ (65/128 : ℝ))
  have hh (n : ℕ) :
      |f n| ≤ C * ((1/2 : ℝ) ^ (15/512 : ℝ)) ^ n * d ^ (65/128 : ℝ) := by
    rw [← Real.rpow_mul_natCast (by norm_num), mul_comm (15/512 : ℝ),
        Real.rpow_natCast_mul (by norm_num)]
    exact interpolate (by positivity) hd hC (abs_nonneg _) (ha n) (hb n)
  exact abs_le.mpr ⟨neg_le.mp (hasSum_le (fun i => (neg_le_abs _).trans (hh i))
      hs.neg upper), hasSum_le (fun i => (le_abs_self _).trans (hh i)) hs upper⟩


/-- Moving one interaction by any signed number of shifts is a continuous
coboundary, with an explicit uniform bound on its transfer function. -/
theorem move_term {X : Type*} [TopologicalSpace X]
    (T : ℤ → X → X) (ht : ∀ j, Continuous (T j))
    (zero : ∀ x, T 0 x = x) (step : ∀ j x, T j (T 1 x) = T (j+1) x)
    (f : X → ℝ) (hf : Continuous f) (B : ℝ) (hb : ∀ x, |f x| ≤ B) (k : ℤ) :
    ∃ g : X → ℝ, Continuous g ∧ (∀ x, |g x| ≤ (k.natAbs:ℝ) * B) ∧
      ∀ x, f x - f (T k x) = g x - g (T 1 x) := by
  let G (a : ℤ) (m : ℕ) (x : X) := ∑ j ∈ range m, f (T (a+j) x)
  have cont (a : ℤ) (m : ℕ) : Continuous (G a m) :=
    continuous_finsetSum _ (fun _ _ => hf.comp (ht _))
  have bound (a : ℤ) (m : ℕ) (x : X) : |G a m x| ≤ (m:ℝ)*B := by
    unfold G
    apply (abs_sum_le_sum_abs _ _).trans
    simpa only [card_range, nsmul_eq_mul] using
      sum_le_card_nsmul (range m) (fun j => |f (T (a+j) x)|) B (fun _ _ => hb _)
  have tel (a : ℤ) (m : ℕ) (x : X) :
      G a m x - G a m (T 1 x) = f (T a x) - f (T (a+m) x) := by
    unfold G
    rw [← sum_sub_distrib]
    simp_rw [step]
    simpa only [Nat.cast_zero, add_zero, Nat.cast_add, Nat.cast_one, add_assoc] using
      sum_range_sub' (fun j : ℕ => f (T (a+j) x)) m
  cases k with
  | ofNat m =>
    refine ⟨G 0 m, cont _ _, bound 0 m, fun x => ?_⟩
    simpa only [zero, zero_add, Int.ofNat_eq_natCast] using (tel 0 m x).symm
  | negSucc m =>
    let a := Int.negSucc m
    have e : a + ((m + 1 : ℕ) : ℤ) = 0 := by simp [a, Int.negSucc_eq]
    refine ⟨fun x => -G a (m+1) x, (cont _ _).neg, fun x => ?_, fun x => ?_⟩
    · rw [abs_neg]
      exact bound a (m+1) x
    · have h := tel a (m+1) x
      rw [e, zero] at h
      change f x - f (T a x) = _
      linarith

/-- Uniformly summable interval interactions with a finite first moment
can all be recentered simultaneously, up to one continuous coboundary. -/
theorem center_series {X ι : Type*} [TopologicalSpace X]
    (T : ℤ → X → X) (ht : ∀ j, Continuous (T j))
    (zero : ∀ x, T 0 x = x) (step : ∀ j x, T j (T 1 x) = T (j+1) x)
    (D : ι → X → ℝ) (hd : ∀ i, Continuous (D i))
    (B : ι → ℝ) (bd : ∀ i x, |D i x| ≤ B i)
    (k : ι → ℤ) (sm : Summable B) (moment : Summable (fun i => ((k i).natAbs:ℝ)*B i)) :
    ∃ u : X → ℝ, Continuous u ∧ ∀ x,
      (∑' i, D i x) = (∑' i, D i (T (k i) x)) + u x - u (T 1 x) := by
  choose g hg bg eq using fun i => move_term T ht zero step (D i) (hd i) (B i) (bd i) (k i)
  have gb (i : ι) (x : X) : ‖g i x‖ ≤ ((k i).natAbs:ℝ)*B i := by
    rw [Real.norm_eq_abs]
    exact bg i x
  refine ⟨fun x => ∑' i, g i x, continuous_tsum hg moment gb, fun x => ?_⟩
  have gs (y : X) : Summable fun i => g i y :=
    .of_norm_bounded moment (fun i => gb i y)
  have ds (z : ι → X) : Summable fun i => D i (z i) :=
    .of_norm_bounded sm (fun i => by rw [Real.norm_eq_abs]; exact bd i _)
  have h : (∑' i, (D i x - D i (T (k i) x))) = ∑' i, (g i x - g i (T 1 x)) :=
    tsum_congr (fun i => eq i x)
  rw [(ds (fun _ => x)).tsum_sub (ds (fun i => T (k i) x)),
      (gs x).tsum_sub (gs (T 1 x))] at h
  linarith

#print axioms move_term
#print axioms center_series
#print axioms holder_sum
#print axioms split_estimate
#print axioms reconstruction
#print axioms interpolate
#print axioms mixed_decay
#print axioms extension_series
end Suspension
