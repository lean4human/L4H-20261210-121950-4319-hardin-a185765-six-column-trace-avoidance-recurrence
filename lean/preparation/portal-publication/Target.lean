import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.SetTheory.Cardinal.NatCard

/-- Main-diagonal trace in natural numbers for the contiguous block at (i, j). -/
def hardinA185765BlockTrace {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin 6) (Fin 2))
    (i : Fin n) (j : Fin 5) : ℕ :=
  Matrix.trace (fun r c : Fin 2 =>
    (A (if r = 0 then i.castSucc else i.succ)
       (if c = 0 then j.castSucc else j.succ)).val)

/-- Both kinds of neighboring blocks have unequal traces. -/
def hardinA185765Admissible {n : ℕ} (A : Matrix (Fin (n + 1)) (Fin 6) (Fin 2)) : Prop :=
  (∀ (i : Fin n) (j k : Fin 5), k.val = j.val + 1 →
    hardinA185765BlockTrace A i j ≠ hardinA185765BlockTrace A i k) ∧
  (∀ (i h : Fin n) (j : Fin 5), h.val = i.val + 1 →
    hardinA185765BlockTrace A i j ≠ hardinA185765BlockTrace A h j)

/-- Count labeled arrays with the specified trace inequalities. -/
noncomputable def hardinA185765Count (n : ℕ) : ℕ :=
  Nat.card {A : Matrix (Fin (n + 1)) (Fin 6) (Fin 2) // hardinA185765Admissible A}

/-- OEIS A185765, the empirical recurrence at every stated index. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 13 ≤ n →
    (hardinA185765Count n : ℤ) =
      (hardinA185765Count (n - 1) : ℤ) + 30 * (hardinA185765Count (n - 2) : ℤ) +
      24 * (hardinA185765Count (n - 3) : ℤ) - 95 * (hardinA185765Count (n - 4) : ℤ) -
      15 * (hardinA185765Count (n - 5) : ℤ) + 64 * (hardinA185765Count (n - 6) : ℤ) -
      116 * (hardinA185765Count (n - 7) : ℤ) + 16 * (hardinA185765Count (n - 8) : ℤ) +
      16 * (hardinA185765Count (n - 9) : ℤ)
