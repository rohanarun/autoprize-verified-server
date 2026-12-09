-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #906)

import Spec
open Autoprize

theorem pick_some_mem : ∀ (bs : List Backend) (b : Backend),
    pickBackend bs = some b → b ∈ bs ∧ eligible b = true
  | [], b, h => by simp [pickBackend] at h
  | c :: rest, b, h => by
    by_cases hc : eligible c = true
    · simp [pickBackend, hc] at h
      subst h
      exact ⟨by simp, hc⟩
    · simp [pickBackend, hc] at h
      have ih := pick_some_mem rest b h
      exact ⟨List.mem_cons_of_mem _ ih.1, ih.2⟩

theorem pick_none_all : ∀ (bs : List Backend),
    pickBackend bs = none → ∀ b, b ∈ bs → eligible b = false
  | [], _, b, hb => by simp at hb
  | c :: rest, h, b, hb => by
    by_cases hc : eligible c = true
    · simp [pickBackend, hc] at h
    · simp [pickBackend, hc] at h
      rcases List.mem_cons.mp hb with hb | hb
      · subst hb
        simpa using hc
      · exact pick_none_all rest h b hb

theorem eligible_true_imp (b : Backend) :
    eligible b = true → b.healthy = true ∧ b.draining = false := by
  cases b with
  | mk n hl dr => cases hl <;> cases dr <;> simp [eligible]

theorem eligible_false_imp (b : Backend) :
    eligible b = false → b.healthy = false ∨ b.draining = true := by
  cases b with
  | mk n hl dr => cases hl <;> cases dr <;> simp [eligible]

theorem solution : Statement := by
  intro bs
  refine ⟨?_, ?_⟩
  · intro b h
    have hm := pick_some_mem bs b h
    exact ⟨hm.1, eligible_true_imp b hm.2⟩
  · intro h b hb
    exact eligible_false_imp b (pick_none_all bs h b hb)
