import Mathlib

open Matrix
open scoped MatrixOrder Matrix.Norms.L2Operator ComplexOrder

universe u

/-- The finite α-z-Rényi divergence on the domain with support inclusion. -/
noncomputable def HiaiAffineRenyi.divergence {d : Type u} [Fintype d] [DecidableEq d]
    (ρ σ : Matrix d d ℂ) (α z : ℝ) : ℝ :=
  if α = 1 then
    (Matrix.trace (ρ * (CFC.log ρ - CFC.log σ))).re / (Matrix.trace ρ).re
  else
    let X := CFC.rpow ρ (α / (2 * z)) * CFC.rpow σ ((1 - α) / (2 * z))
    let Q := (Matrix.trace (CFC.rpow (Xᴴ * X) z)).re
    Real.log (Q / (Matrix.trace ρ).re) / (α - 1)

/-- Hiai's Remark 3.2 for positive slopes and support inclusion. -/
def wishpool_target_prop : Prop :=
  ∀ (d : Type u) [Fintype d] [DecidableEq d] (ρ σ : Matrix d d ℂ),
    ρ.PosSemidef → σ.PosSemidef → ρ ≠ 0 →
    (∀ x : d → ℂ, σ *ᵥ x = 0 → ρ *ᵥ x = 0) →
    ∀ κ z₀ : ℝ, 0 < κ → 0 ≤ z₀ →
      MonotoneOn (fun α => HiaiAffineRenyi.divergence ρ σ α (κ * α + z₀))
        (Set.Ioi (0 : ℝ))
