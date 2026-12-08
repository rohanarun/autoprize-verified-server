-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #115)

import Spec
import Init
import Std

open Autoprize

private theorem sumFin_mono {n : Nat} (a b : GCounter n)
    (h : ∀ i, a i ≤ b i) : sumFin n a ≤ sumFin n b := by
  induction n with
  | zero => exact Nat.le_refl 0
  | succ n ih =>
    exact Nat.add_le_add (h (Fin.last n))
      (ih (fun j => a j.castSucc) (fun j => b j.castSucc) (fun j => h j.castSucc))

private theorem sumFin_inc {n : Nat} (a : GCounter n) (i : Fin n) :
    sumFin n (inc a i) = sumFin n a + 1 := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    have below (j : Fin n) : j.castSucc ≠ Fin.last n :=
      Fin.ne_of_lt (Fin.castSucc_lt_last j)
    refine Fin.lastCases (motive := fun k => sumFin (n + 1) (inc a k) = sumFin (n + 1) a + 1)
      ?_ ?_ i
    · change inc a (Fin.last n) (Fin.last n) + sumFin n (fun j => inc a (Fin.last n) j.castSucc) =
        (a (Fin.last n) + sumFin n (fun j => a j.castSucc)) + 1
      simp [inc, below, Nat.add_right_comm]
    · intro k
      change inc a k.castSucc (Fin.last n) + sumFin n (fun j => inc a k.castSucc j.castSucc) =
        (a (Fin.last n) + sumFin n (fun j => a j.castSucc)) + 1
      simp only [inc, Ne.symm (below k), ite_false, Fin.castSucc_inj]
      change a (Fin.last n) + sumFin n (inc (fun j => a j.castSucc) k) = _
      rw [ih, Nat.add_assoc]

theorem solution : Autoprize.Statement := by
  intro n
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro a b
    funext i
    exact Nat.max_comm (a i) (b i)
  · intro a b c
    funext i
    exact Nat.max_assoc (a i) (b i) (c i)
  · intro a
    funext i
    exact Nat.max_self (a i)
  · intro a b
    exact sumFin_mono a (merge a b) (fun i => Nat.le_max_left (a i) (b i))
  · exact sumFin_inc
