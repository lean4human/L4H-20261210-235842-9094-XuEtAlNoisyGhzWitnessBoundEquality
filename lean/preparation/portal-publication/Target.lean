import Mathlib

open scoped BigOperators
open Matrix

abbrev XuGhzWord (n d : ℕ) := Fin n → Fin d

noncomputable def xuGhzRankOne {ι : Type*} (ψ : ι → ℂ) : Matrix ι ι ℂ :=
  Matrix.vecMulVec ψ (star ψ)

def xuGhzIsUnit {ι : Type*} [Fintype ι] (ψ : ι → ℂ) : Prop :=
  (∑ x, Complex.normSq (ψ x)) = 1

noncomputable def xuGhzVector (n d : ℕ) : XuGhzWord n d → ℂ := by
  classical
  exact fun x => if ∃ j : Fin d, ∀ i, x i = j then (Real.sqrt d : ℂ)⁻¹ else 0

def xuGhzIsBiseparable {n d : ℕ} (φ : XuGhzWord n d → ℂ) : Prop :=
  xuGhzIsUnit φ ∧ ∃ a : Finset (Fin n), a.Nonempty ∧ aᶜ.Nonempty ∧
    ∃ u : (a → Fin d) → ℂ, ∃ v : (↥aᶜ → Fin d) → ℂ,
      ∀ x, φ x = u (fun i => x i) * v (fun i => x i)

noncomputable def xuGhzSupport (n d : ℕ) : Matrix (XuGhzWord n d) (XuGhzWord n d) ℂ := by
  classical
  exact diagonal fun x => if (Finset.univ.image x).card ≤ 2 then 1 else 0

noncomputable def xuGhzWitness (n d : ℕ) : Matrix (XuGhzWord n d) (XuGhzWord n d) ℂ :=
  (1 / (d : ℝ)) • xuGhzSupport n d - xuGhzRankOne (xuGhzVector n d)

noncomputable def xuGhzNoisyState (n d : ℕ) (p : ℝ) :
    Matrix (XuGhzWord n d) (XuGhzWord n d) ℂ :=
  (p / (d : ℝ) ^ n) • 1 + (1 - p) • xuGhzRankOne (xuGhzVector n d)

noncomputable def xuGhzWitnessValue (n d : ℕ) (p : ℝ) : ℝ :=
  (trace (xuGhzNoisyState n d p * xuGhzWitness n d)).re

noncomputable def xuGhzPureMeasure {n d : ℕ} (ψ : XuGhzWord n d → ℂ) : ℝ :=
  1 - sSup {t : ℝ | ∃ φ, xuGhzIsBiseparable φ ∧ t = Complex.normSq (star φ ⬝ᵥ ψ)}

noncomputable def xuGhzConvexRoof {n d : ℕ}
    (ρ : Matrix (XuGhzWord n d) (XuGhzWord n d) ℂ) : ℝ :=
  sInf {t : ℝ | ∃ (k : ℕ) (a : Fin k → ℝ) (ψ : Fin k → XuGhzWord n d → ℂ),
    (∀ i, 0 ≤ a i) ∧ (∑ i, a i) = 1 ∧ (∀ i, xuGhzIsUnit (ψ i)) ∧
    ρ = ∑ i, a i • xuGhzRankOne (ψ i) ∧ t = ∑ i, a i * xuGhzPureMeasure (ψ i)}

noncomputable def xuGhzConjugate (n d : ℕ) (r : ℝ) : ℝ :=
  sSup {t : ℝ | ∃ ψ φ, xuGhzIsUnit ψ ∧ xuGhzIsBiseparable φ ∧
    t = (star ψ ⬝ᵥ ((r • xuGhzWitness n d + xuGhzRankOne φ) *ᵥ ψ)).re - 1}

noncomputable def xuGhzOptimizedBound (n d : ℕ) (p : ℝ) : ℝ :=
  sSup {t : ℝ | ∃ r : ℝ, t = r * xuGhzWitnessValue n d p - xuGhzConjugate n d r}

def wishpool_target_prop : Prop :=
  ∀ n d : ℕ, 3 ≤ n → 3 ≤ d → ∀ p : ℝ, 0 ≤ p → p ≤ 1 →
    xuGhzOptimizedBound n d p = xuGhzConvexRoof (xuGhzNoisyState n d p)
