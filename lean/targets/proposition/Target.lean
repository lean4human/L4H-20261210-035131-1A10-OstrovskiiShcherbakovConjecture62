import Mathlib.Analysis.Complex.Norm
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases

open scoped BigOperators ComplexConjugate
open Classical in
noncomputable def selfConjugate {n : ℕ} (z : Fin n → ℂ) : Prop :=
  (∀ i, (z i).im ≠ 0 → ∃ j, z j = conj (z i)) ∧
    (∀ x : ℝ, Even ((Finset.univ.filter fun i => z i = (x : ℂ)).card))

noncomputable def e {n : ℕ} (d : ℕ) (z : Fin n → ℂ) : ℂ :=
  ∑ s ∈ (Finset.univ : Finset (Fin n)).powersetCard d, ∏ i ∈ s, z i

noncomputable def h {n : ℕ} (d : ℕ) (z : Fin n → ℂ) : ℂ :=
  ∑ s : Sym (Fin n) d, (s.val.map z).prod

open Classical in
noncomputable def schurHook {n : ℕ} (a b : ℕ) (z : Fin n → ℂ) : ℂ :=
  ∑ c : Fin n, ∑ arm : Sym (Fin n) a,
    ∑ leg ∈ (Finset.univ : Finset (Fin n)).powersetCard b,
      if (∀ i ∈ arm.val, c ≤ i) ∧ (∀ j ∈ leg, c < j)
      then z c * (arm.val.map z).prod * (∏ j ∈ leg, z j) else 0

noncomputable def Q (t n k : ℕ) (ζ : Fin n → ℂ) : ℂ :=
  ∑ d ∈ Finset.range (t - n + 1),
    (-1 : ℂ) ^ d * ((t.choose (n + d) : ℂ) * schurHook d (n - k - 1) ζ) /
      ((t.choose n : ℂ) * e (n - k) ζ)

def wishpool_target_prop : Prop :=
  ∀ k n t : ℕ, k < n → n ≤ t → ∀ z : Fin n → ℂ,
    selfConjugate z → (∀ i, ‖z i‖ ≤ 1) →
      ‖Q t n k (z + 1)‖ ≤ 1 ∧
        ((∀ i, 0 ≤ (z i).re) →
          ‖schurHook (t - n) (n - k - 1) z‖ ≤ (t.choose n : ℝ) * ‖e (n - k) z‖)
