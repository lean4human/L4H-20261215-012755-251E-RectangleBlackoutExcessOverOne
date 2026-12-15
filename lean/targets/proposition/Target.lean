import Mathlib

/-- Points of an n-row, m-column grid, in column-row order. -/
abbrev RectangleBlackoutExcessOverOnePoint (n m : ℕ) := Fin m × Fin n

private def RectangleBlackoutExcessOverOneColumn {n m : ℕ}
    (p : RectangleBlackoutExcessOverOnePoint n m) : ℤ :=
  (p.1.val : ℤ)

private def RectangleBlackoutExcessOverOneRow {n m : ℕ}
    (p : RectangleBlackoutExcessOverOnePoint n m) : ℤ :=
  (p.2.val : ℤ)

/-- At corner a, the edges to b and c are perpendicular, with d opposite a. -/
def RectangleBlackoutExcessOverOneIsRectangle {n m : ℕ}
    (corners : Finset (RectangleBlackoutExcessOverOnePoint n m)) : Prop :=
  ∃ a b c d : RectangleBlackoutExcessOverOnePoint n m,
    corners = {a, b, c, d} ∧ corners.card = 4 ∧
    (RectangleBlackoutExcessOverOneColumn b - RectangleBlackoutExcessOverOneColumn a) *
        (RectangleBlackoutExcessOverOneColumn c - RectangleBlackoutExcessOverOneColumn a) +
      (RectangleBlackoutExcessOverOneRow b - RectangleBlackoutExcessOverOneRow a) *
        (RectangleBlackoutExcessOverOneRow c - RectangleBlackoutExcessOverOneRow a) = 0 ∧
    RectangleBlackoutExcessOverOneColumn a + RectangleBlackoutExcessOverOneColumn d =
      RectangleBlackoutExcessOverOneColumn b + RectangleBlackoutExcessOverOneColumn c ∧
    RectangleBlackoutExcessOverOneRow a + RectangleBlackoutExcessOverOneRow d =
      RectangleBlackoutExcessOverOneRow b + RectangleBlackoutExcessOverOneRow c

/-- Equal visible corner sets identify the same rectangle. -/
def RectangleBlackoutExcessOverOneValid {n m : ℕ}
    (S : Finset (RectangleBlackoutExcessOverOnePoint n m)) : Prop :=
  ∀ C D : Finset (RectangleBlackoutExcessOverOnePoint n m),
    RectangleBlackoutExcessOverOneIsRectangle C → RectangleBlackoutExcessOverOneIsRectangle D →
      (C \ S) = (D \ S) → C = D

/-- The affirmative answer to Pemmasani's excess-over-one question. -/
def wishpool_target_prop : Prop :=
  ∃ n m : ℕ, 4 ≤ min n m ∧
    ∃ S : Finset (RectangleBlackoutExcessOverOnePoint n m),
      RectangleBlackoutExcessOverOneValid S ∧ n + m < S.card
