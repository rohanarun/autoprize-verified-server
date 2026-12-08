-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #262)

import Spec
open Autoprize

theorem goaway_inv : ∀ s, Reachable s →
    (∀ sid ∈ s.openedIds, sid ≤ s.maxOpened) ∧
    (s.goawaySent = true → s.maxOpened ≤ s.lastStream) := by
  intro s h
  induction h with
  | base => simp
  | @step s0 s1 _ hs ih =>
    obtain ⟨ihA, ihB⟩ := ih
    cases hs with
    | openStream sid h1 h2 =>
      refine ⟨fun x hx => ?_, fun hg => ?_⟩
      · show x ≤ sid
        have hx' : x = sid ∨ x ∈ s0.openedIds := List.mem_cons.mp hx
        rcases hx' with hx' | hx'
        · omega
        · have := ihA x hx'
          omega
      · exact h2 hg
    | sendGoaway b h1 h2 =>
      refine ⟨ihA, fun _ => ?_⟩
      show s0.maxOpened ≤ b
      cases hgs : s0.goawaySent
      · exact h1 hgs
      · exact (h2 hgs).2

theorem solution : Statement := by
  intro s h
  obtain ⟨hA, hB⟩ := goaway_inv s h
  refine ⟨hA, ?_⟩
  intro hg sid hsid
  have h1 := hA sid hsid
  have h2 := hB hg
  omega
