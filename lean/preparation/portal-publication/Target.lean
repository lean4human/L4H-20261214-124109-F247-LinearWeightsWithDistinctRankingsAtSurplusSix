import Mathlib

open scoped BigOperators

abbrev SurplusSixAgent (k : ℕ) := Fin 3 ⊕ Fin k
abbrev SurplusSixGood (k : ℕ) := Fin 9 ⊕ Fin k
abbrev SurplusSixOwners (k : ℕ) := SurplusSixGood k → SurplusSixAgent k
abbrev SurplusSixWeights (k : ℕ) := SurplusSixAgent k → SurplusSixGood k → ℕ

def surplusSixBundle {k : ℕ} (f : SurplusSixOwners k) (i : SurplusSixAgent k) :
    Finset (SurplusSixGood k) :=
  Finset.univ.filter fun g => f g = i

def surplusSixValue {k : ℕ} (w : SurplusSixWeights k) (i : SurplusSixAgent k)
    (s : Finset (SurplusSixGood k)) : ℕ :=
  ∑ g ∈ s, w i g

def surplusSixCutValue {k : ℕ} (w : SurplusSixWeights k) (f : SurplusSixOwners k)
    (i j : SurplusSixAgent k) (cut : SurplusSixGood k → Bool) (side : Bool) : ℕ :=
  surplusSixValue w i (((surplusSixBundle f i) ∪ (surplusSixBundle f j)).filter
    fun g => cut g = side)

def surplusSixBenchmark {k : ℕ} (w : SurplusSixWeights k) (f : SurplusSixOwners k)
    (i j : SurplusSixAgent k) : ℕ :=
  (Finset.univ : Finset (SurplusSixGood k → Bool)).sup fun cut =>
    min (surplusSixCutValue w f i j cut true) (surplusSixCutValue w f i j cut false)

def surplusSixPairScore {k : ℕ} (w : SurplusSixWeights k) (f : SurplusSixOwners k)
    (i j : SurplusSixAgent k) : ℚ :=
  if i = j ∨ surplusSixBenchmark w f i j = 0 then 1
  else min 1 ((surplusSixValue w i (surplusSixBundle f i) : ℚ) /
    surplusSixBenchmark w f i j)

def surplusSixAllocationScore {k : ℕ} (w : SurplusSixWeights k)
    (f : SurplusSixOwners k) : ℚ :=
  (Finset.univ : Finset (SurplusSixAgent k × SurplusSixAgent k)).inf'
    ⟨(Sum.inl (0 : Fin 3), Sum.inl (0 : Fin 3)), Finset.mem_univ _⟩
    fun p => surplusSixPairScore w f p.1 p.2

/-- The surplus-six branch of Wu, Hou and Dong's fourth question in Section 6. -/
def wishpool_target_prop : Prop :=
  ∃ (w : (k : ℕ) → SurplusSixWeights k) (C : ℕ), 0 < C ∧
    ∀ k : ℕ,
      (Fintype.card (SurplusSixAgent k) = k + 3 ∧ Fintype.card (SurplusSixGood k) = k + 9) ∧
      (∀ i g, 0 < w k i g ∧ w k i g ≤ C * (k + 9)) ∧
      (∀ i, Function.Injective (w k i)) ∧
      (∀ i j, i ≠ j → ∃ g h, w k i g < w k i h ∧ w k j h < w k j g) ∧
      _root_.Matrix.rank
        (Matrix.of (fun i g => (w k i g : ℝ)) :
          Matrix (SurplusSixAgent k) (SurplusSixGood k) ℝ) =
        Fintype.card (SurplusSixAgent k) ∧
      (∀ f : SurplusSixOwners k, surplusSixAllocationScore (w k) f ≤ (78 : ℚ) / 79)
