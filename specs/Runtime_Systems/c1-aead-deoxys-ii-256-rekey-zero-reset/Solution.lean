-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1427)

import Spec
open Autoprize

theorem send_limit (a : PDeoxysIi2569Acc) :
    (PDeoxysIi2569Send a).limit = a.limit := by
  unfold PDeoxysIi2569Send
  split <;> rfl

theorem send_inv_step (a : PDeoxysIi2569Acc)
    (h1 : a.total = a.epoch * a.limit + a.sent) (h2 : a.sent < a.limit) :
    (PDeoxysIi2569Send a).total = (PDeoxysIi2569Send a).epoch * a.limit + (PDeoxysIi2569Send a).sent ∧
    (PDeoxysIi2569Send a).sent < a.limit := by
  unfold PDeoxysIi2569Send
  split
  · refine ⟨?_, ?_⟩
    · show a.total + 1 = a.epoch * a.limit + (a.sent + 1)
      omega
    · show a.sent + 1 < a.limit
      omega
  · have hs : a.sent + 1 = a.limit := by omega
    have hm : (a.epoch + 1) * a.limit = a.epoch * a.limit + a.limit := Nat.succ_mul _ _
    refine ⟨?_, ?_⟩
    · show a.total + 1 = (a.epoch + 1) * a.limit + 0
      omega
    · show 0 < a.limit
      omega

theorem sendN_inv (n : Nat) : ∀ a : PDeoxysIi2569Acc,
    a.total = a.epoch * a.limit + a.sent → a.sent < a.limit →
    (PDeoxysIi2569SendN n a).total = (PDeoxysIi2569SendN n a).epoch * a.limit + (PDeoxysIi2569SendN n a).sent := by
  induction n with
  | zero =>
    intro a h1 _
    exact h1
  | succ k ih =>
    intro a h1 h2
    have hl : (PDeoxysIi2569Send a).limit = a.limit := send_limit a
    have g := send_inv_step a h1 h2
    have g1 : (PDeoxysIi2569Send a).total = (PDeoxysIi2569Send a).epoch * (PDeoxysIi2569Send a).limit + (PDeoxysIi2569Send a).sent := by
      rw [hl]; exact g.1
    have g2 : (PDeoxysIi2569Send a).sent < (PDeoxysIi2569Send a).limit := by
      rw [hl]; exact g.2
    have h := ih (PDeoxysIi2569Send a) g1 g2
    rw [hl] at h
    first
      | exact h
      | (simp only [PDeoxysIi2569SendN]; exact h)
      | simpa [PDeoxysIi2569SendN] using h

theorem solution : Statement := by
  intro n a h1 _ h3
  exact sendN_inv n a h1 h3
