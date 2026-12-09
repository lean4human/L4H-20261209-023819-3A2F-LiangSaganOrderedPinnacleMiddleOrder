import Mathlib.Data.Fintype.Card
import Mathlib.Order.Lattice

/-- A peak has two adjacent positions, both with strictly smaller values. -/
def orderedPinnaclePeak {n : ℕ} (p : Equiv.Perm (Fin n)) (j : Fin n) : Prop :=
  ∃ l r : Fin n, l.val + 1 = j.val ∧ j.val + 1 = r.val ∧ p l < p j ∧ p r < p j

/-- Read the peak values from left to right. The value `v` represents `v.val + 1`. -/
noncomputable def orderedPinnacleWord {n : ℕ} (p : Equiv.Perm (Fin n)) : List (Fin n) := by
  classical
  exact ((List.finRange n).filter fun j => decide (orderedPinnaclePeak p j)).map p

/-- Count the smaller values to the right of a specified value. -/
noncomputable def inversionTopCount {n : ℕ} (p : Equiv.Perm (Fin n)) (v : Fin n) : ℕ := by
  classical
  exact (Finset.univ.filter fun w => w < v ∧ p.symm v < p.symm w).card

def pinnacleMiddleLe {n : ℕ} (p q : Equiv.Perm (Fin n)) : Prop :=
  ∀ v, inversionTopCount p v ≤ inversionTopCount q v

def orderedPinnacleFibre (n : ℕ) (σ : List (Fin n)) :=
  {p : Equiv.Perm (Fin n) // orderedPinnacleWord p = σ}

/-- Liang–Sagan, Question 8.6(a), on attainable ordered pinnacle words. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (σ : List (Fin n)), Nonempty (orderedPinnacleFibre n σ) →
    ∃ L : DistribLattice (orderedPinnacleFibre n σ),
      ∀ x y : orderedPinnacleFibre n σ, L.le x y ↔ pinnacleMiddleLe x.1 y.1
