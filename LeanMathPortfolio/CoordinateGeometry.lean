import Mathlib

/-!
# Coordinate geometry and signed double area

The oriented double area of a triangle has useful algebraic invariants.
These are proved symbolically for arbitrary real coordinates rather than
by checking a few numerical examples.
-/

namespace LeanMathPortfolio
namespace Geometry

structure Point where
  x : ℝ
  y : ℝ

/-- Translate a planar point by `(dx, dy)`. -/
def translate (dx dy : ℝ) (p : Point) : Point :=
  ⟨p.x + dx, p.y + dy⟩

/-- Multiply both coordinates by the same scale factor. -/
def scale (t : ℝ) (p : Point) : Point :=
  ⟨t * p.x, t * p.y⟩

/-- Horizontal shear leaves signed triangle area unchanged. -/
def shear (t : ℝ) (p : Point) : Point :=
  ⟨p.x + t * p.y, p.y⟩

/-- Twice the signed area of the triangle `(a, b, c)`. -/
def doubleArea (a b c : Point) : ℝ :=
  (b.x - a.x) * (c.y - a.y) - (b.y - a.y) * (c.x - a.x)

/-- Reversing the last two vertices changes the orientation sign. -/
theorem swap_vertices (a b c : Point) :
    doubleArea a c b = -doubleArea a b c := by
  unfold doubleArea
  ring

/-- Cyclically permuting vertices preserves oriented double area. -/
theorem cyclic_vertices (a b c : Point) :
    doubleArea b c a = doubleArea a b c := by
  unfold doubleArea
  ring

/-- Degenerate triangles have zero oriented double area. -/
theorem repeated_vertex (a b : Point) :
    doubleArea a b a = 0 := by
  simp [doubleArea]

/-- Repeated endpoints also give a degenerate triangle. -/
theorem repeated_first_vertices (a b : Point) :
    doubleArea a a b = 0 := by
  simp [doubleArea]

/-- Oriented double area is invariant under translations of the plane. -/
theorem translation_invariant (a b c : Point) (dx dy : ℝ) :
    doubleArea (translate dx dy a) (translate dx dy b) (translate dx dy c) =
      doubleArea a b c := by
  simp [doubleArea, translate] <;> ring

/-- Under a uniform scaling, double area scales by the square of the factor. -/
theorem scale_squared (a b c : Point) (t : ℝ) :
    doubleArea (scale t a) (scale t b) (scale t c) =
      t ^ 2 * doubleArea a b c := by
  simp [doubleArea, scale] <;> ring

/-- A horizontal shear preserves oriented area. -/
theorem shear_invariant (a b c : Point) (t : ℝ) :
    doubleArea (shear t a) (shear t b) (shear t c) =
      doubleArea a b c := by
  simp [doubleArea, shear] <;> ring

/-- The area of a triangle based at the origin is a determinant. -/
theorem origin_det (bx byCoord cx cy : ℝ) :
    doubleArea ⟨0, 0⟩ ⟨bx, byCoord⟩ ⟨cx, cy⟩ = bx * cy - byCoord * cx := by
  simp [doubleArea]

/-- A concrete coordinate-geometry instance, with orientation. -/
theorem concrete_double_area :
    doubleArea ⟨0, 0⟩ ⟨4, 0⟩ ⟨1, 3⟩ = 12 := by
  norm_num [doubleArea]

/-- Swapping two vertices negates the same concrete instance. -/
theorem concrete_reversed_area :
    doubleArea ⟨0, 0⟩ ⟨1, 3⟩ ⟨4, 0⟩ = -12 := by
  norm_num [doubleArea]

/-- The area of a translated reference triangle remains unchanged. -/
theorem concrete_translated_area (dx dy : ℝ) :
    doubleArea (translate dx dy ⟨0, 0⟩)
        (translate dx dy ⟨4, 0⟩) (translate dx dy ⟨1, 3⟩) = 12 := by
  rw [translation_invariant]
  exact concrete_double_area

end Geometry
end LeanMathPortfolio
