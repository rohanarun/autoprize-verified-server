-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #756)

import Spec
open Autoprize

theorem choose_eq_min (s e j : Nat) :
    chooseRenewalTime s e j = min (s + j) e := by
  rfl

theorem choose_bounds (s e j : Nat) (h : s ≤ e) :
    s ≤ chooseRenewalTime s e j ∧ chooseRenewalTime s e j ≤ e := by
  rw [choose_eq_min]
  first
    | omega
    | (rw [Nat.min_def]; split <;> omega)
    | (constructor
       · exact Nat.le_min.mpr ⟨Nat.le_add_right s j, h⟩
       · exact Nat.min_le_right (s + j) e)

theorem choose_le_now (now s e j : Nat) (h : s ≤ e) (hn : e ≤ now) :
    chooseRenewalTime s e j ≤ now :=
  Nat.le_trans (choose_bounds s e j h).2 hn

theorem renew_now (now s e j : Nat) (h : s ≤ e) (hn : e ≤ now) :
    shouldRenewNow now s e j = true := by
  unfold shouldRenewNow
  exact decide_eq_true (choose_le_now now s e j h hn)

theorem solution : Statement :=
  ⟨fun s e j h => choose_bounds s e j h,
   fun now s e j h hn => renew_now now s e j h hn⟩
