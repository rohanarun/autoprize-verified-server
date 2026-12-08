-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #396)

import Spec
open Autoprize

theorem prune_len_le (win now : Nat) (log : List Nat) :
    (pruneLog win now log).length ≤ log.length := by
  unfold pruneLog
  exact List.length_filter_le _ _

theorem mem_prune (win now : Nat) (log : List Nat) (t : Nat)
    (h : t ∈ pruneLog win now log) : now - win ≤ t ∧ t ≤ now := by
  unfold pruneLog at h
  rw [List.mem_filter] at h
  exact of_decide_eq_true h.2

theorem tick_inv (win limit now : Nat) (log : List Nat)
    (hs : log.length ≤ limit) :
    (pruneLog win now log).length ≤ limit ∧
    (∀ t ∈ pruneLog win now log, now - win ≤ t ∧ t ≤ now) := by
  refine ⟨Nat.le_trans (prune_len_le win now log) hs, ?_⟩
  intro t ht
  exact mem_prune win now log t ht

theorem push_inv (win limit now : Nat) (log : List Nat)
    (hlt : (pruneLog win now log).length < limit) :
    (now :: pruneLog win now log).length ≤ limit ∧
    (∀ t ∈ now :: pruneLog win now log, now - win ≤ t ∧ t ≤ now) := by
  refine ⟨?_, ?_⟩
  · rw [List.length_cons]
    exact Nat.succ_le_of_lt hlt
  · intro t ht
    rcases List.mem_cons.mp ht with h | h
    · rw [h]
      exact ⟨Nat.sub_le _ _, Nat.le_refl _⟩
    · exact mem_prune win now log t h

theorem step_inv (win limit : Nat) (s s' : RlState)
    (hs : s.log.length ≤ limit) (hst : Step win limit s s') :
    s'.log.length ≤ limit ∧ (∀ t ∈ s'.log, s'.now - win ≤ t ∧ t ≤ s'.now) := by
  cases hst
  · exact tick_inv win limit _ s.log hs
  · rename_i hlt
    exact push_inv win limit s.now s.log hlt

theorem solution : Statement := by
  intro win limit s hr
  induction hr with
  | base =>
    refine ⟨Nat.zero_le _, ?_⟩
    intro t ht
    have h0 : t ∈ ([] : List Nat) := ht
    cases h0
  | step _ hst ih =>
    exact step_inv win limit _ _ ih.1 hst
