import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.SpecialFunctions.Gamma.Digamma

/-- The function Q in Qi–Mortici §1.1. -/
noncomputable def qiMorticiExpDigammaDefect (x : ℝ) : ℝ :=
  Real.exp (logDeriv Real.Gamma (x + 1)) - x

/-- The complete monotonicity conjecture on the positive real half-line. -/
def wishpool_target_prop : Prop :=
  ContDiffOn ℝ ⊤ qiMorticiExpDigammaDefect (Set.Ioi 0) ∧
    ∀ (k : ℕ) (x : ℝ), 0 < x →
      0 ≤ (-1 : ℝ) ^ k * iteratedDeriv k qiMorticiExpDigammaDefect x
