import LeanMathPortfolio

/-!
Controlled examples, not collected model outputs.
A successful build certifies each declaration as written. It does not by
itself decide whether a candidate answers the requested mathematical task.
-/
namespace LeanMathPortfolio.FidelityDemo

-- Requested target: square monotonicity on the nonnegative real domain.
theorem target (x y : ℝ) (hx : 0 ≤ x) (hxy : x ≤ y) :
    x ^ 2 ≤ y ^ 2 :=
  Audit.square_monotone_nonneg x y hx hxy

-- Same target even though the independent hypotheses appear in another order.
theorem reordered (x y : ℝ) (hxy : x ≤ y) (hx : 0 ≤ x) :
    x ^ 2 ≤ y ^ 2 :=
  target x y hx hxy

-- A true theorem, but not a satisfactory answer to the requested target.
theorem narrowed (x y : ℝ) (hx : 1 ≤ x) (hxy : x ≤ y) :
    x ^ 2 ≤ y ^ 2 :=
  target x y (le_trans (by norm_num) hx) hxy

-- A genuine target input that the narrower candidate excludes.
theorem excluded_zero : (0 : ℝ) ≤ 0 ∧ (0 : ℝ) ≤ 1 ∧ ¬ ((1 : ℝ) ≤ 0) := by
  norm_num

-- This is provable by contradiction regardless of the conclusion.
theorem vacuous (x y : ℝ) (hx : 0 ≤ x) (hneg : x < 0) (_hxy : x ≤ y) :
    x ^ 2 ≤ y ^ 2 :=
  (not_lt_of_ge hx hneg).elim

theorem vacuous_guard_impossible (x : ℝ) : ¬ (0 ≤ x ∧ x < 0) := by
  rintro ⟨hx, hneg⟩
  exact not_lt_of_ge hx hneg

-- Proof of an easier output: no ordering of the two squares is needed.
theorem weaker_output (x y : ℝ) (_hx : 0 ≤ x) (_hxy : x ≤ y) :
    0 ≤ y ^ 2 :=
  sq_nonneg y

-- In isolation the weaker predicate does not imply the ordering predicate.
-- This pair is not within the target guard; compare conclusions separately.
theorem output_predicate_counterexample :
    0 ≤ (0 : ℝ) ^ 2 ∧ ¬ ((1 : ℝ) ^ 2 ≤ (0 : ℝ) ^ 2) := by
  norm_num

-- Refuting the unrestricted false claim is a different task from repairing it.
theorem refutation : ¬ Audit.ClaimSquareMonotone :=
  Audit.square_not_globally_monotone

end LeanMathPortfolio.FidelityDemo
