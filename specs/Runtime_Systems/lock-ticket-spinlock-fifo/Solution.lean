-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #502)

import Spec
open Autoprize

namespace Autoprize

theorem step_props {a b : TicketLock} (h : TicketStep a b)
    (ha : a.nowServing ≤ a.nextTicket) :
    b.nowServing ≤ b.nextTicket ∧ a.nextTicket ≤ b.nextTicket ∧ a.nowServing ≤ b.nowServing := by
  cases h with
  | takeTicket => exact ⟨Nat.le_succ_of_le ha, Nat.le_succ _, Nat.le_refl _⟩
  | unlock hh => exact ⟨hh, Nat.le_refl _, Nat.le_succ _⟩

theorem reach_props {s1 s2 : TicketLock} (hr : TicketReach s1 s2) :
    s1.nowServing ≤ s1.nextTicket →
    s2.nowServing ≤ s2.nextTicket ∧ s1.nextTicket ≤ s2.nextTicket ∧ s1.nowServing ≤ s2.nowServing := by
  induction hr with
  | refl =>
    intro h0
    exact ⟨h0, Nat.le_refl _, Nat.le_refl _⟩
  | step _ hs ih =>
    intro h0
    obtain ⟨a, b, c⟩ := ih h0
    obtain ⟨d, e, f⟩ := step_props hs a
    exact ⟨d, Nat.le_trans b e, Nat.le_trans c f⟩

end Autoprize

theorem solution : Statement := by
  intro s1 s2 h0 hr
  exact Autoprize.reach_props hr h0
