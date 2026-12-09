-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #807)

import Spec
open Autoprize

theorem openCrit_count (st st' : CritOpened) (c : CritStream)
    (h : openCrit st c = some st') : critCount st' = critCount st + 1 := by
  obtain ⟨a, b, d⟩ := st
  cases c <;> cases a <;> cases b <;> cases d <;> simp [openCrit] at h <;> subst h <;> simp [critCount]

theorem critCount_le (st : CritOpened) : critCount st ≤ 3 := by
  obtain ⟨a, b, d⟩ := st
  cases a <;> cases b <;> cases d <;> simp [critCount]

theorem run_count : ∀ (cs : List CritStream) (st st' : CritOpened),
    runCrit st cs = some st' → critCount st' = critCount st + cs.length
  | [], st, st', h => by
      simp [runCrit] at h
      subst h
      simp
  | c :: cs, st, st', h => by
      simp only [runCrit] at h
      cases ho : openCrit st c with
      | none => simp [ho] at h
      | some s =>
          simp only [ho] at h
          have h1 := run_count cs s st' h
          have h2 := openCrit_count st s c ho
          simp only [List.length_cons]
          omega

theorem solution : Statement := by
  intro st st' cs h
  have h1 := run_count cs st st' h
  have h2 := critCount_le st'
  exact ⟨h1, by omega⟩
