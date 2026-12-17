import Mathlib

/-- Ordinary area of a triangle in Cartesian coordinates. -/
noncomputable def erdos1086Area (p q r : ℝ × ℝ) : ℝ :=
  |(q.1 - p.1) * (r.2 - p.2) - (q.2 - p.2) * (r.1 - p.1)| / 2

/-- Count each three-element vertex set of the specified area once. -/
noncomputable def erdos1086AreaCount (points : Finset (ℝ × ℝ)) (area : ℝ) : ℕ := by
  classical
  exact ((points.powersetCard 3).filter fun vertices =>
    ∃ p q r : ℝ × ℝ, vertices = {p, q, r} ∧ erdos1086Area p q r = area).card

/-- Maximum multiplicity of a freely chosen positive area among (n) planar points. -/
noncomputable def erdos1086MaxEqualAreaCount (n : ℕ) : ℕ :=
  sSup {count : ℕ | ∃ (points : Finset (ℝ × ℝ)) (area : ℝ),
    points.card = n ∧ 0 < area ∧ erdos1086AreaCount points area = count}

def wishpool_target_prop : Prop :=
  Asymptotics.IsTheta Filter.atTop
    (fun n : ℕ => (erdos1086MaxEqualAreaCount n : ℝ))
    (fun n : ℕ => (n : ℝ) ^ 2 * Real.log (Real.log (n : ℝ)))
