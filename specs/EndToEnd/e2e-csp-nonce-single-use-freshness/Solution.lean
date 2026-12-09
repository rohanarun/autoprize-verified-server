-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #411)

import Spec
open Autoprize

theorem step_pres (n : Nat) (rs : List (Nat × Nat)) (respId : Nat)
    (h1 : ∀ r ∈ rs, r.2 < n) (h2 : (rs.map Prod.snd).Nodup) (h3 : rs.length = n) :
    (∀ r ∈ (respId, n) :: rs, r.2 < n + 1) ∧
    (((respId, n) :: rs).map Prod.snd).Nodup ∧
    ((respId, n) :: rs).length = n + 1 := by
  refine ⟨?_, ?_, ?_⟩
  · intro r hr
    rcases List.mem_cons.mp hr with rfl | hr
    · simp
    · have := h1 r hr
      omega
  · rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, h2⟩
    intro hm
    obtain ⟨r, hr, he⟩ := List.mem_map.mp hm
    have := h1 r hr
    omega
  · simp [h3]

theorem solution : Statement := by
  intro s hs
  induction hs with
  | base => simp
  | step _ hstep ih =>
    cases hstep with
    | emitResponse respId =>
      exact step_pres _ _ respId ih.1 ih.2.1 ih.2.2
