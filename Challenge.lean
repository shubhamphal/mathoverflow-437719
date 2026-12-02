module

public import Mathlib.Analysis.Convex.Segment
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
public import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
public import Mathlib.MeasureTheory.Measure.Hausdorff
public import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

@[expose] public section

namespace Mathoverflow437719

open MeasureTheory
open scoped ENNReal

/-- The Euclidean plane `ℝ²`. -/
abbrev Plane := EuclideanSpace ℝ (Fin 2)

/-- A closed regular polygonal region with nonempty interior and piecewise-linear frontier. -/
def PolygonalRegion (S : Set Plane) : Prop :=
  IsCompact S ∧ (interior S).Nonempty ∧ closure (interior S) = S ∧
    ∃ (n : ℕ) (u v : Fin n → Plane), frontier S = ⋃ i, segment ℝ (u i) (v i)

/-- A simple polygon is a polygonal region with the topology of the closed disk. -/
def Polygon (S : Set Plane) : Prop :=
  PolygonalRegion S ∧ Nonempty (S ≃ₜ Metric.closedBall (0 : Plane) 1)

/-- A finite polygonal equidissection of `A` into `B` by Euclidean isometries. -/
structure Dissection (A B : Set Plane) where
  /-- Number of pieces in the dissection. -/
  n : ℕ
  /-- The pieces covering `A`. -/
  piece : Fin n → Set Plane
  /-- The rigid motion applied to each piece. -/
  move : Fin n → Plane ≃ᵢ Plane
  /-- Every piece is a closed polygonal region. -/
  polygonal : ∀ i, PolygonalRegion (piece i)
  /-- The pieces cover `A`. -/
  cover : (⋃ i, piece i) = A
  /-- The moved pieces cover `B`. -/
  coverMoved : (⋃ i, move i '' piece i) = B
  /-- Distinct pieces have disjoint interiors. -/
  disjointPieces : Pairwise (fun i j => Disjoint (interior (piece i)) (interior (piece j)))
  /-- Distinct moved pieces have disjoint interiors. -/
  disjointMoved : Pairwise (fun i j =>
    Disjoint (interior (move i '' piece i)) (interior (move j '' piece j)))

/-- Total interior cut length of a dissection, measured once via `1`-dimensional Hausdorff
measure. -/
noncomputable def cost {A B : Set Plane} (D : Dissection A B) : ℝ≥0∞ :=
  (Measure.hausdorffMeasure 1) ((⋃ i, frontier (D.piece i)) \ frontier A)

/-- An equidissection is convex and orientation-preserving if every piece is convex and every rigid
motion is a direct Euclidean isometry (a rotation composed with a translation). -/
def IsConvexOrientationPreserving {A B : Set Plane} (D : Dissection A B) : Prop :=
  (∀ i, Convex ℝ (D.piece i)) ∧
    ∀ i, ∃ c s : ℝ, c ^ 2 + s ^ 2 = 1 ∧
      ∀ z : Plane,
        (D.move i z).ofLp 0 = (D.move i 0).ofLp 0 + c * z.ofLp 0 - s * z.ofLp 1 ∧
        (D.move i z).ofLp 1 = (D.move i 0).ofLp 1 + s * z.ofLp 0 + c * z.ofLp 1

/-- Negative resolution of MathOverflow #437719 (Noah Schweber, 2023). -/
theorem mathoverflow_437719 :
    ¬ (∀ (A B : Set Plane), Polygon A → Polygon B → volume A = volume B →
      ∃ D : Dissection A B, ∀ E : Dissection A B, cost D ≤ cost E) := by
  sorry

/-- Sharp rational-sided two-triangle counterexample with unattained infimal cut length `1/99`. -/
theorem exists_triangles_cost_glb_unattained :
    ∃ (p₀ p₁ p₂ q₀ q₁ q₂ : Plane) (A B : Set Plane),
      Polygon A ∧ Polygon B ∧ volume A = volume B ∧
      A = convexHull ℝ ({p₀, p₁, p₂} : Set Plane) ∧
      B = convexHull ℝ ({q₀, q₁, q₂} : Set Plane) ∧
      dist p₀ p₁ = 1 ∧ dist p₀ p₂ = 1330133 / 1336533 ∧ dist p₁ p₂ = 26600 / 1336533 ∧
      dist q₀ q₁ = 10001 / 9999 ∧ dist q₀ q₂ = 399 / 401 ∧ dist q₁ q₂ = 200 / 9999 ∧
      IsGLB (Set.range (cost : Dissection A B → ℝ≥0∞)) (ENNReal.ofReal (1 / 99)) ∧
      (∀ D : Dissection A B, ENNReal.ofReal (1 / 99) < cost D) ∧
      (∀ ε : ℝ, 0 < ε → ∃ D : Dissection A B,
        IsConvexOrientationPreserving D ∧ cost D < ENNReal.ofReal (1 / 99 + ε)) := by
  sorry

end Mathoverflow437719

end
