import Mathlib

/-!
# Formal proof audits

Proof-evaluation tasks should separate a mathematically true claim from
an appealing but unsound proof. We formalize counterexamples to several
common bad generalizations, and formalize corrected statements.
-/

namespace LeanMathPortfolio
namespace Audit

/-- False claim: every real number is idempotent under squaring. -/
def ClaimEveryRealIdempotent : Prop := ∀ x : ℝ, x ^ 2 = x

/-- A concrete counterexample disproves the tempting general claim. -/
theorem not_every_real_idempotent : ¬ ClaimEveryRealIdempotent := by
  intro h
  have htwo := h 2
  norm_num at htwo

/-- False claim: an arbitrary real square preserves the order relation. -/
def ClaimSquareMonotone : Prop :=
  ∀ x y : ℝ, x ≤ y → x ^ 2 ≤ y ^ 2

/-- Squaring is not globally monotone on all real numbers. -/
theorem square_not_globally_monotone : ¬ ClaimSquareMonotone := by
  intro h
  have hxy : (-2 : ℝ) ≤ 1 := by norm_num
  have hbad := h (-2) 1 hxy
  norm_num at hbad

/-- A corrected square-monotonicity result with a nonnegativity condition. -/
theorem square_monotone_nonneg (x y : ℝ)
    (hx : 0 ≤ x) (hxy : x ≤ y) : x ^ 2 ≤ y ^ 2 := by
  have hy : 0 ≤ y := le_trans hx hxy
  nlinarith [mul_nonneg (sub_nonneg.mpr hxy) (add_nonneg hx hy)]

/-!
## Square monotonicity: specification checks

The portfolio owner selected three checks: weaken the hypothesis, test zero
as a boundary, and ask whether the real-order argument transfers to complex
numbers. These checks were formalized with AI assistance after the interview.
-/

/-- Keeping only the nonnegativity of `y` is insufficient, even at `y = 0`. -/
theorem square_monotone_right_nonneg_false :
    ¬ (∀ x y : ℝ, 0 ≤ y → x ≤ y → x ^ 2 ≤ y ^ 2) := by
  intro h
  have hbad : (-1 : ℝ) ^ 2 ≤ (0 : ℝ) ^ 2 :=
    h (-1) 0 (by norm_num) (by norm_num)
  norm_num at hbad

/-- A zero lower endpoint is allowed by the corrected theorem. -/
theorem square_monotone_zero_left (y : ℝ) (hy : 0 ≤ y) :
    (0 : ℝ) ^ 2 ≤ y ^ 2 :=
  square_monotone_nonneg 0 y le_rfl hy

/-- At the zero upper endpoint, the corrected hypotheses force equality. -/
theorem square_monotone_zero_right (x : ℝ) (hx : 0 ≤ x) (hxy : x ≤ 0) :
    x = 0 ∧ x ^ 2 = (0 : ℝ) ^ 2 := by
  have hx0 : x = 0 := le_antisymm hxy hx
  exact ⟨hx0, congrArg (fun t : ℝ => t ^ 2) hx0⟩

/-- No nonnegativity predicate on the complex numbers can make every square
nonnegative while excluding `-1`: the square of the imaginary unit is `-1`. -/
theorem complex_square_sign_obstruction (nonneg : ℂ → Prop)
    (hSquare : ∀ z : ℂ, nonneg (z ^ 2))
    (hNegOne : ¬ nonneg (-1 : ℂ)) : False := by
  have hI := hSquare Complex.I
  rw [Complex.I_sq] at hI
  exact hNegOne hI

/-- False claim: `ab = 0` implies `a = 0` alone. -/
def ClaimZeroProductLeftOnly : Prop :=
  ∀ a b : ℝ, a * b = 0 → a = 0

/-- The multiplier zero defeats the invalid cancellation step. -/
theorem zero_product_left_only_false : ¬ ClaimZeroProductLeftOnly := by
  intro h
  have hbad : (1 : ℝ) = 0 := h 1 0 (by norm_num)
  norm_num at hbad

/-- The correct version preserves the full disjunction. -/
theorem zero_product_correct (a b : ℝ) (h : a * b = 0) :
    a = 0 ∨ b = 0 := by
  exact mul_eq_zero.mp h

/-- Cancellation is valid if the other factor is explicitly nonzero. -/
theorem zero_product_with_nonzero (a b : ℝ)
    (h : a * b = 0) (hb : b ≠ 0) : a = 0 := by
  rcases mul_eq_zero.mp h with ha | hbzero
  · exact ha
  · exact False.elim (hb hbzero)

/-- False claim: two arbitrary real numbers have the same square iff equal. -/
def ClaimEqualSquaresInjective : Prop :=
  ∀ x y : ℝ, x ^ 2 = y ^ 2 → x = y

/-- Opposite numbers have identical squares, so the claim fails. -/
theorem square_not_injective_on_reals : ¬ ClaimEqualSquaresInjective := by
  intro h
  have heq : (-1 : ℝ) ^ 2 = (1 : ℝ) ^ 2 := by norm_num
  have hbad := h (-1) 1 heq
  norm_num at hbad

/-- Equal squares yield equality OR opposite values. -/
theorem equal_squares_correct (x y : ℝ) (h : x ^ 2 = y ^ 2) :
    x = y ∨ x = -y := by
  have hprod : (x - y) * (x + y) = 0 := by
    nlinarith
  rcases mul_eq_zero.mp hprod with hleft | hright
  · left
    linarith
  · right
    linarith

/-- A false universal rule about division by a zero-valued quantity. -/
def ClaimDivisionByZeroRecoversNumerator : Prop :=
  ∀ x : ℝ, (x / 0) * 0 = x

/-- In a field, division by zero is defined, but cancellation is invalid. -/
theorem division_by_zero_cancellation_false :
    ¬ ClaimDivisionByZeroRecoversNumerator := by
  intro h
  have hbad := h 1
  norm_num at hbad

/-- The corrected cancellation statement has a nonzero denominator. -/
theorem division_cancellation_correct (x y : ℝ) (hy : y ≠ 0) :
    (x / y) * y = x := by
  field_simp

/-- The implication `x²=1 → x=1` is false over the reals. -/
def ClaimSquareOneOnlyPositive : Prop :=
  ∀ x : ℝ, x ^ 2 = 1 → x = 1

/-- A negative root witnesses the missing case. -/
theorem square_one_positive_only_false : ¬ ClaimSquareOneOnlyPositive := by
  intro h
  have hs : (-1 : ℝ) ^ 2 = 1 := by norm_num
  have hbad := h (-1) hs
  norm_num at hbad

/-- The corrected specification retains both roots of the equation. -/
theorem square_one_correct (x : ℝ) (h : x ^ 2 = 1) :
    x = 1 ∨ x = -1 := by
  have hf : (x - 1) * (x + 1) = 0 := by nlinarith
  rcases mul_eq_zero.mp hf with hl | hr
  · left
    linarith
  · right
    linarith

end Audit
end LeanMathPortfolio
