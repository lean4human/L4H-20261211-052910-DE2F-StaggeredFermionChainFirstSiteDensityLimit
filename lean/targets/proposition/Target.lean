import Mathlib

open scoped BigOperators Matrix

def wishpool_target_prop : Prop := by
  classical
  exact
    let Config (N : ℕ) :=
      {s : Fin N → Bool // ∀ i j : Fin N, i.val + 1 = j.val →
        ¬ (s i = true ∧ s j = true)}
    let particleCount (N : ℕ) (s : Config N) : ℕ :=
      (Finset.univ.filter fun i : Fin N => s.val i = true).card
    let supercharge (N : ℕ) (y : ℝ) : Matrix (Config N) (Config N) ℂ :=
      fun s t =>
        ∑ i : Fin N,
          if t.val i = true ∧ s.val = Function.update t.val i false then
            let coupling : ℝ := if i.val % 3 = 2 then 1 else y
            let occupiedToTheLeft :=
              (Finset.univ.filter fun j : Fin N => j < i ∧ t.val j = true).card
            (coupling : ℂ) * (-1 : ℂ) ^ occupiedToTheLeft
          else 0
    let chainLength (k : ℕ) := 3 * (k + 1)
    let isGroundState (k : ℕ) (y : ℝ) (ψ : Config (chainLength k) → ℂ) : Prop :=
      let Q := supercharge (chainLength k) y
      let H := Q * Q.conjTranspose + Q.conjTranspose * Q
      ψ ≠ 0 ∧ H.mulVec ψ = 0 ∧
        ∀ s : Config (chainLength k), particleCount (chainLength k) s ≠ k + 1 → ψ s = 0
    let firstDensity (k : ℕ) (ψ : Config (chainLength k) → ℂ) : ℝ :=
      let firstSite : Fin (chainLength k) := ⟨0, by dsimp [chainLength]; omega⟩
      let weight (s : Config (chainLength k)) : ℝ := Complex.normSq (ψ s)
      (∑ s : Config (chainLength k), if s.val firstSite = true then weight s else 0) /
        (∑ s : Config (chainLength k), weight s)
    let limitValue (y : ℝ) : ℝ :=
      let x := |y|
      if x < 1 then
        (1 + 12 * x ^ 2 + 24 * x ^ 4 - (1 + 8 * x ^ 2) * Real.sqrt (1 + 8 * x ^ 2)) /
          (32 * x ^ 2)
      else
        (1 - 4 * x ^ 2 + 8 * x ^ 4 - 8 * x * (x ^ 2 - 1) * Real.sqrt (x ^ 2 - 1)) /
          (16 * x ^ 2)
    ∀ y : ℝ, y ≠ 0 →
      ∃ ρ : ℕ → ℝ,
        (∀ k : ℕ,
          (∃ ψ : Config (chainLength k) → ℂ, isGroundState k y ψ) ∧
          (∀ ψ : Config (chainLength k) → ℂ, isGroundState k y ψ →
            ρ k = firstDensity k ψ)) ∧
        Filter.Tendsto ρ Filter.atTop (nhds (limitValue y))
