-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #82)

import Spec

open Autoprize

private def Bounded (s : State) := s.connWin ≤ maxWindow ∧ ∀ i, s.streamWin i ≤ maxWindow

private theorem bounds {s : State} (reach : Reachable s) : Bounded s := by
  induction reach with
  | init => exact ⟨by decide, fun _ => (by decide : initWindow ≤ maxWindow)⟩
  | step _ st ih =>
    obtain ⟨hc, hw⟩ := ih
    cases st <;> unfold Bounded <;> dsimp <;> try exact ⟨hc, hw⟩
    case recvData =>
      exact ⟨Nat.le_trans (Nat.sub_le ..) hc, fun i => by split <;> grind⟩
    case connWindowUpdate => exact ⟨by assumption, hw⟩
    case streamWindowUpdate => exact ⟨hc, fun i => by split <;> grind⟩

private theorem closedStep {s t : State} {i : Nat}
    (st : Step s t) (h : s.streams i = .closed) : t.streams i = .closed := by
  cases st <;> dsimp <;> grind

private theorem idleStep {s t : State} {i lim : Nat}
    (st : Step s t) (hg : s.goawayLastId = some lim) (hi : s.streams i = .idle)
    (hl : lim < i) :
    (∃ lim', t.goawayLastId = some lim' ∧ lim' < i) ∧ t.streams i = .idle := by
  cases st <;> dsimp <;> try (exact ⟨⟨lim, hg, hl⟩, hi⟩)
  case recvHeaders sid e odd idle ok =>
    refine ⟨⟨lim, hg, hl⟩, ?_⟩
    rw [hg] at ok
    change sid ≤ lim at ok
    simp [show i ≠ sid by omega, hi]
  case recvData => exact ⟨⟨lim,hg,hl⟩, by grind⟩
  case sendEndStream => exact ⟨⟨lim,hg,hl⟩, by grind⟩
  case recvRstStream => exact ⟨⟨lim,hg,hl⟩, by grind⟩
  case sendGoaway last hm => exact ⟨⟨last, rfl, Nat.lt_of_le_of_lt (hm lim hg) hl⟩,hi⟩

theorem solution : Autoprize.Statement := by
  refine ⟨fun _ => bounds, ?_, ?_⟩
  · intro s t i reach steps h
    induction steps with
    | refl => exact h
    | step st _ ih => exact ih (.step reach st) (closedStep st h)
  · intro s t i lim reach steps hg hi hl
    induction steps generalizing lim with
    | refl => exact hi
    | step st _ ih =>
      obtain ⟨⟨m, hm, hlt⟩, h⟩ := idleStep st hg hi hl
      exact ih m (.step reach st) hm h hlt
