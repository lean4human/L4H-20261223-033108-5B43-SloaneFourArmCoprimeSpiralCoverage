import Mathlib.Data.Nat.Sqrt
import Mathlib.Data.Nat.GCD.Basic

def armPlace (step : ℕ) : ℤ × ℤ :=
  let k := step / 4
  let ring := Nat.sqrt k
  let r : ℤ := ring
  let t : ℤ := k - ring * ring
  match (step % 4 + ring) % 4 with
  | 0 => (-r + t, -r)
  | 1 => (r, 1 - r + t)
  | 2 => (-1 + r - t, 1 + r)
  | _ => (-1 - r, r - t)

def armNear (i j : ℕ) : Prop :=
  let p := armPlace i
  let q := armPlace j
  p ≠ q ∧ (p.1 - q.1).natAbs ≤ 1 ∧ (p.2 - q.2).natAbs ≤ 1

def armAllowed (a : ℕ → ℕ) (j x : ℕ) : Prop :=
  1 < x ∧ ∀ i < j, a i ≠ x ∧ (armNear i j → Nat.Coprime x (a i))

def armInitial (a : ℕ → ℕ) : Prop :=
  a 0 = 2 ∧ a 1 = 3 ∧ a 2 = 5 ∧ a 3 = 7

def armGreedy (a : ℕ → ℕ) (j : ℕ) : Prop :=
  armAllowed a j (a j) ∧ ∀ x : ℕ, armAllowed a j x → a j ≤ x

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, armInitial a ∧ (∀ j : ℕ, 4 ≤ j → armGreedy a j) ∧
    ∀ m : ℕ, 1 < m → ∃ j : ℕ, a j = m
