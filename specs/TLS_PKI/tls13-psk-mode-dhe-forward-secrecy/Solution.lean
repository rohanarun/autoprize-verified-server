-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #380)

import Spec
open Autoprize

theorem inv_established (s : ServerHs) (h : Reachable true s) :
    s.established = true → s.hasDhe = true ∧ (s.mode = .fullDhe ∨ s.mode = .pskDhe) := by
  induction h with
  | base =>
    intro h
    cases h
  | step _ hs _ =>
    cases hs with
    | finishFull _ => intro _; exact ⟨rfl, Or.inl rfl⟩
    | finishPskDhe _ => intro _; exact ⟨rfl, Or.inr rfl⟩
    | finishPskOnly _ hp => cases hp

theorem mode_ne_pskOnly (m : KexMode) (h : m = .fullDhe ∨ m = .pskDhe) : m ≠ .pskOnly := by
  rcases h with h | h
  · subst h
    intro hc
    cases hc
  · subst h
    intro hc
    cases hc

theorem solution : Statement := by
  intro s hr he
  obtain ⟨h1, h2⟩ := inv_established s hr he
  exact ⟨h1, h2, mode_ne_pskOnly s.mode h2⟩
