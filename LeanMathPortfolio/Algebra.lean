import Mathlib

/-!
# Algebra, inequalities, and proof certificates

Reference solutions use explicit hypotheses and algebraic certificates.
They deliberately avoid proof holes and unchecked numerical approximations.
-/

namespace LeanMathPortfolio
namespace Algebra

section Identities

variable (x y z : ℝ)

/-- A basic, parametric polynomial identity. -/
theorem square_of_sum :
    (x + y) ^ 2 = x ^ 2 + 2 * x * y + y ^ 2 := by
  ring

/-- Squaring a difference, retaining the mixed term. -/
theorem square_of_difference :
    (x - y) ^ 2 = x ^ 2 - 2 * x * y + y ^ 2 := by
  ring

/-- The difference-of-squares factorization. -/
theorem difference_of_squares :
    x ^ 2 - y ^ 2 = (x - y) * (x + y) := by
  ring

/-- The symmetric cubic expansion. -/
theorem cube_of_sum :
    (x + y) ^ 3 = x ^ 3 + 3 * x ^ 2 * y + 3 * x * y ^ 2 + y ^ 3 := by
  ring

/-- Cubic difference in factored form. -/
theorem difference_of_cubes :
    x ^ 3 - y ^ 3 = (x - y) * (x ^ 2 + x * y + y ^ 2) := by
  ring

/-- A three-variable quadratic expansion. -/
theorem square_of_three_terms :
    (x + y + z) ^ 2 =
      x ^ 2 + y ^ 2 + z ^ 2 + 2 * x * y + 2 * x * z + 2 * y * z := by
  ring

/-- A factorization useful for comparing two squared quantities. -/
theorem squared_difference_identity :
    (x + z) ^ 2 - (y + z) ^ 2 = (x - y) * (x + y + 2 * z) := by
  ring

end Identities

section CompletingTheSquare

/-- Completing the square in a monic quadratic polynomial. -/
theorem complete_square (x p q : ℝ) :
    x ^ 2 + p * x + q = (x + p / 2) ^ 2 + q - p ^ 2 / 4 := by
  ring

/-- The equation produced by completing the square is equivalent to the original. -/
theorem quadratic_equation_iff (x p q : ℝ) :
    x ^ 2 + p * x + q = 0 ↔ (x + p / 2) ^ 2 = p ^ 2 / 4 - q := by
  constructor
  · intro h
    nlinarith [complete_square x p q]
  · intro h
    nlinarith [complete_square x p q]

/-- A quadratic has a certified global lower bound. -/
theorem quadratic_lower_bound (x : ℝ) :
    2 ≤ x ^ 2 - 6 * x + 11 := by
  nlinarith [sq_nonneg (x - 3)]

/-- The minimum is attained at the vertex; not merely bounded. -/
theorem quadratic_minimum_attained :
    (3 : ℝ) ^ 2 - 6 * 3 + 11 = 2 := by
  norm_num

/-- A parameterized square proves a lower bound for every real input. -/
theorem shifted_square_lower_bound (x h k : ℝ) :
    k ≤ (x - h) ^ 2 + k := by
  nlinarith [sq_nonneg (x - h)]

end CompletingTheSquare

section Inequalities

/-- The key two-term AM-GM inequality, without division assumptions. -/
theorem two_term_square_bound (x y : ℝ) :
    2 * x * y ≤ x ^ 2 + y ^ 2 := by
  nlinarith [sq_nonneg (x - y)]

/-- Reversing a quadratic inequality by an exact factorization. -/
theorem squared_order_certificate (x y : ℝ) (h : 0 ≤ x - y)
    (h' : 0 ≤ x + y) : y ^ 2 ≤ x ^ 2 := by
  have hm : 0 ≤ (x - y) * (x + y) := mul_nonneg h h'
  nlinarith

/-- Two-dimensional Cauchy–Schwarz proved by a sum-of-squares certificate. -/
theorem cauchy_schwarz_two (a b c d : ℝ) :
    (a * c + b * d) ^ 2 ≤ (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2) := by
  have h : 0 ≤ (a * d - b * c) ^ 2 := sq_nonneg _
  have cert :
      (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2) - (a * c + b * d) ^ 2 =
      (a * d - b * c) ^ 2 := by
    ring
  linarith

/-- The geometric-area analogue of the preceding determinant certificate. -/
theorem cross_term_bound (a b c d : ℝ) :
    (a * d - b * c) ^ 2 ≤ (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2) := by
  have h : 0 ≤ (a * c + b * d) ^ 2 := sq_nonneg _
  have cert :
      (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2) - (a * d - b * c) ^ 2 =
      (a * c + b * d) ^ 2 := by
    ring
  linarith

/-- A simple zero-product problem with explicit alternative conclusions. -/
theorem factored_equation (x : ℝ)
    (h : (x - 2) * (x + 3) = 0) : x = 2 ∨ x = -3 := by
  rcases mul_eq_zero.mp h with hleft | hright
  · left
    linarith
  · right
    linarith

/-- Conversely, either candidate root solves the factored equation. -/
theorem factored_equation_converse (x : ℝ)
    (h : x = 2 ∨ x = -3) : (x - 2) * (x + 3) = 0 := by
  rcases h with h | h
  · rw [h]
    norm_num
  · rw [h]
    norm_num

/-- A complete characterization, combining the two proof directions. -/
theorem factored_equation_iff (x : ℝ) :
    (x - 2) * (x + 3) = 0 ↔ x = 2 ∨ x = -3 := by
  constructor
  · exact factored_equation x
  · exact factored_equation_converse x

end Inequalities

end Algebra
end LeanMathPortfolio
