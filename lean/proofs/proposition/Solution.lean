-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.Divergence.AlphaZAffine.Result

theorem wishpool_solution : wishpool_target_prop := by
  intro d _ _ ρ σ hρ hσ hρ0 hs κ z₀ hκ hz₀
  exact D5.S3.Quantum.Divergence.AlphaZAffine.result hρ hσ hρ0 hs hκ hz₀
