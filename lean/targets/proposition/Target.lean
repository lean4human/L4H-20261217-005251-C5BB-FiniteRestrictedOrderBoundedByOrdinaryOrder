import Mathlib

open Filter
open scoped BigOperators

-- Repetitions are allowed in the ordinary basis property.
def erdos338HasOrder (A : Set ℕ) (h : ℕ) : Prop :=
  ∀ᶠ m in atTop, ∃ S : Multiset ℕ, (∀ x ∈ S, x ∈ A) ∧ S.card ≤ h ∧ S.sum = m

-- A finset represents pairwise distinct summands.
def erdos338HasRestrictedOrder (A : Set ℕ) (t : ℕ) : Prop :=
  ∀ᶠ m in atTop, ∃ S : Finset ℕ, (∀ x ∈ S, x ∈ A) ∧ S.card ≤ t ∧ ∑ x ∈ S, x = m

def wishpool_target_prop : Prop :=
  ∃ f : ℕ → ℕ, ∀ (A : Set ℕ) (h : ℕ), erdos338HasOrder A h →
    (∃ t, erdos338HasRestrictedOrder A t) → erdos338HasRestrictedOrder A (f h)
