import Mathlib

open MeasureTheory

abbrev MoserPlane := EuclideanSpace ℝ (Fin 2)

def moserUnitInterval : Set ℝ := Set.Icc 0 1

/-- Length is the variation on the unit interval. The linear isometry may reverse orientation. -/
def moserCoversUnitArcs (K : Set MoserPlane) : Prop :=
  ∀ γ : ℝ → MoserPlane,
    ContinuousOn γ moserUnitInterval →
    eVariationOn γ moserUnitInterval = 1 →
    ∃ (e : MoserPlane ≃ₗᵢ[ℝ] MoserPlane) (a : MoserPlane),
      Set.MapsTo (fun t => e (γ t) + a) moserUnitInterval K

noncomputable def moserPolarUnit (θ : ℝ) : MoserPlane :=
  WithLp.toLp 2 ![Real.cos θ, Real.sin θ]

def moserWetzelSector : Set MoserPlane :=
  {x | ∃ r θ : ℝ, 0 ≤ r ∧ r ≤ 1 ∧ 0 ≤ θ ∧ θ ≤ Real.pi / 6 ∧
    x = r • moserPolarUnit θ}

/-- The chord joins the boundary points at angles t and pi divided by six, in radians. -/
def moserOneSidedTrim (t : ℝ) : Set MoserPlane :=
  moserWetzelSector ∩
    {x | inner ℝ x (moserPolarUnit ((t + Real.pi / 6) / 2)) ≤
      Real.cos ((Real.pi / 6 - t) / 2)}

def moserDiameterOneConvexCover (K : Set MoserPlane) : Prop :=
  IsCompact K ∧ Convex ℝ K ∧ moserCoversUnitArcs K ∧ Metric.diam K = 1

def moserMinimizesDiameterOneArea (K : Set MoserPlane) : Prop :=
  moserDiameterOneConvexCover K ∧
    ∀ L : Set MoserPlane, moserDiameterOneConvexCover L → volume K ≤ volume L

def wishpool_target_prop : Prop :=
  ∃ K : Set MoserPlane, moserMinimizesDiameterOneArea K ∧
    volume K < volume (moserOneSidedTrim (Real.pi / 12))
