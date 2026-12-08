-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #287)

import Spec
open Autoprize

theorem inv : ∀ s, Reachable s →
    (∀ r ∈ s.executed, r.idempotent = true) ∧ (s.executed.map EarlyReq.nonce).Nodup ∧
    ∀ r ∈ s.executed, r.nonce ∈ s.seen := by
  intro s h
  induction h with
  | base => simp
  | step _ hs ih =>
    obtain ⟨h1, h2, h3⟩ := ih
    cases hs with
    | acceptEarly r hid hn =>
      dsimp only
      refine ⟨?_, ?_, ?_⟩
      · intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hid
        · exact h1 x hx
      · simp only [List.map_cons]
        refine List.nodup_cons.mpr ⟨?_, h2⟩
        intro hm
        obtain ⟨x, hx, hxe⟩ := List.mem_map.mp hm
        exact hn (hxe ▸ h3 x hx)
      · intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact List.mem_cons_self
        · exact List.mem_cons_of_mem _ (h3 x hx)
    | rejectEarly r => exact ⟨h1, h2, h3⟩

theorem solution : Autoprize.Statement := by
  intro s h
  have ⟨a, b, _⟩ := inv s h
  exact ⟨a, b⟩
