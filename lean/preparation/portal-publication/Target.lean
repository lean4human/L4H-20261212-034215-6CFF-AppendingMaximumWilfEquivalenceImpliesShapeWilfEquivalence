import Mathlib

def wishpool_target_prop : Prop :=
  let appendMax {k : ℕ} (p : Equiv.Perm (Fin k)) (i : Fin (k + 1)) : ℕ :=
    if h : i.val < k then (p ⟨i.val, h⟩).val else k
  let occurs {k n : ℕ} (height : Fin n → ℕ) (pat : Fin k → ℕ)
      (p : Equiv.Perm (Fin n)) : Prop :=
    ∃ cols : Fin k ↪o Fin n,
      (∀ i j : Fin k, pat i < pat j ↔ p (cols i) < p (cols j)) ∧
      (∀ i j : Fin k, (p (cols j)).val < height (cols i))
  let avoidCount {k n : ℕ} (height : Fin n → ℕ) (pat : Fin k → ℕ) : ℕ :=
    Nat.card {p : Equiv.Perm (Fin n) //
      (∀ i : Fin n, (p i).val < height i) ∧ ¬ occurs height pat p}
  ∀ (k l : ℕ) (α : Equiv.Perm (Fin k)) (β : Equiv.Perm (Fin l)),
    (∀ n : ℕ,
      avoidCount (fun _ : Fin n => n) (appendMax α) =
        avoidCount (fun _ : Fin n => n) (appendMax β)) →
    ∀ (n : ℕ) (height : Fin n → ℕ), Antitone height →
      (∀ i : Fin n, height i ≤ n) →
      avoidCount height (fun i : Fin k => (α i).val) =
        avoidCount height (fun i : Fin l => (β i).val)
