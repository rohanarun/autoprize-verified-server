-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #443)

import Spec
open Autoprize

namespace AutoprizeSol

theorem so_tail (a : LogEntry) (l : List LogEntry) :
    StrictlyOrdered (a :: l) → StrictlyOrdered l := by
  intro h
  cases l with
  | nil => simp [StrictlyOrdered]
  | cons c r =>
    simp only [StrictlyOrdered] at h
    exact h.2

theorem so_head : ∀ (l : List LogEntry) (a : LogEntry),
    StrictlyOrdered (a :: l) → ∀ b, b ∈ l → a.lsn < b.lsn
  | [], a, _, b, hb => by simp at hb
  | c :: r, a, h, b, hb => by
    simp only [StrictlyOrdered] at h
    have h1 : a.lsn < c.lsn := h.1
    have h2 := so_head r c h.2
    simp only [List.mem_cons] at hb
    rcases hb with hb | hb
    · subst hb
      exact h1
    · have := h2 b hb
      omega

theorem so_cons (a : LogEntry) (l : List LogEntry) :
    (∀ b, b ∈ l → a.lsn < b.lsn) → StrictlyOrdered l → StrictlyOrdered (a :: l) := by
  intro hh hl
  cases l with
  | nil => simp [StrictlyOrdered]
  | cons c r =>
    simp only [StrictlyOrdered]
    exact ⟨hh c (by simp), hl⟩

theorem so_filter (p : LogEntry → Bool) : ∀ (l : List LogEntry),
    StrictlyOrdered l → StrictlyOrdered (l.filter p)
  | [], _ => by simp [StrictlyOrdered]
  | a :: t, h => by
    have ht : StrictlyOrdered t := so_tail a t h
    have hh := so_head t a h
    have ih := so_filter p t ht
    by_cases hp : p a = true
    · rw [List.filter_cons_of_pos hp]
      apply so_cons
      · intro b hb
        exact hh b (List.mem_filter.mp hb).1
      · exact ih
    · rw [List.filter_cons_of_neg hp]
      exact ih

theorem mem_replay (ckpt : Nat) (wal : List LogEntry) :
    ∀ e, e ∈ replayAfter ckpt wal → ckpt < e.lsn := by
  intro e he
  unfold replayAfter at he
  have h2 := (List.mem_filter.mp he).2
  exact of_decide_eq_true h2

end AutoprizeSol

theorem solution : Statement := by
  intro ckpt wal h
  refine ⟨?_, AutoprizeSol.mem_replay ckpt wal⟩
  unfold replayAfter
  exact AutoprizeSol.so_filter _ wal h
