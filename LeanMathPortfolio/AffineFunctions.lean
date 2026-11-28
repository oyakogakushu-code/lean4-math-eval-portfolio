import Mathlib

/-!
# Affine functions from the point-slope representation

This module formalizes methods commonly used in secondary-school mathematics.
A line is represented by a slope and a known point rather than requiring
students to guess an intercept first.
-/

namespace LeanMathPortfolio
namespace Affine

/-- Value of the affine line of slope `s` through `(x₀, y₀)`. -/
def throughPoint (s x₀ y₀ x : ℝ) : ℝ := s * (x - x₀) + y₀

/-- The point specified in the constructor lies on the line. -/
theorem passes_through (s x₀ y₀ : ℝ) :
    throughPoint s x₀ y₀ x₀ = y₀ := by
  simp [throughPoint]

/-- Horizontal changes produce the expected change in height. -/
theorem difference_rule (s x₀ y₀ x₁ x₂ : ℝ) :
    throughPoint s x₀ y₀ x₂ - throughPoint s x₀ y₀ x₁ =
      s * (x₂ - x₁) := by
  unfold throughPoint
  ring

/-- The point-slope and slope-intercept forms define the same line. -/
theorem slope_intercept_identity (s x₀ y₀ x : ℝ) :
    throughPoint s x₀ y₀ x = s * x + (y₀ - s * x₀) := by
  unfold throughPoint
  ring

/-- A vertical translation changes only the line's output. -/
theorem vertical_translation (s x₀ y₀ x t : ℝ) :
    throughPoint s x₀ (y₀ + t) x = throughPoint s x₀ y₀ x + t := by
  unfold throughPoint
  ring

/-- Translating both the x-coordinate and the anchor has no effect. -/
theorem horizontal_reanchoring (s x₀ y₀ x t : ℝ) :
    throughPoint s (x₀ + t) y₀ (x + t) = throughPoint s x₀ y₀ x := by
  unfold throughPoint
  ring

/-- The line can be re-anchored at any of its own points. -/
theorem reanchor (s x₀ y₀ x₁ x : ℝ) :
    throughPoint s x₁ (throughPoint s x₀ y₀ x₁) x =
      throughPoint s x₀ y₀ x := by
  unfold throughPoint
  ring

/-- Negating the slope reflects the line through its anchor point. -/
theorem opposite_slope (s x₀ y₀ x : ℝ) :
    throughPoint s x₀ y₀ x + throughPoint (-s) x₀ y₀ x = 2 * y₀ := by
  unfold throughPoint
  ring

/-- Midpoint values agree with the average of the two endpoint values. -/
theorem midpoint_property (s x₀ y₀ a b : ℝ) :
    throughPoint s x₀ y₀ ((a + b) / 2) =
      (throughPoint s x₀ y₀ a + throughPoint s x₀ y₀ b) / 2 := by
  unfold throughPoint
  ring

/-- A weighted interpolation certificate valid for arbitrary real weights. -/
theorem interpolation (s x₀ y₀ a b t : ℝ) :
    throughPoint s x₀ y₀ ((1 - t) * a + t * b) =
      (1 - t) * throughPoint s x₀ y₀ a + t * throughPoint s x₀ y₀ b := by
  unfold throughPoint
  ring

/-- Two points on the same line satisfy its slope constraint. -/
theorem satisfies_slope (s x₀ y₀ x₁ x₂ : ℝ) :
    throughPoint s x₀ y₀ x₂ - throughPoint s x₀ y₀ x₁ = s * (x₂ - x₁) := by
  exact difference_rule s x₀ y₀ x₁ x₂

/-- The familiar special case of a line through `(2, 5)` of slope `3`. -/
theorem concrete_line_value : throughPoint 3 2 5 7 = 20 := by
  norm_num [throughPoint]

/-- Two algebraically different point-slope descriptions of the same line. -/
theorem concrete_reanchoring (x : ℝ) :
    throughPoint 3 2 5 x = throughPoint 3 7 20 x := by
  unfold throughPoint
  ring

end Affine
end LeanMathPortfolio
