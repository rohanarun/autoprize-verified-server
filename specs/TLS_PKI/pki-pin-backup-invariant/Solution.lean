-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #713)

import Spec
open Autoprize

theorem solution : Statement := by
  intro activeChain pinset b b2 _ hb _ hne
  refine ⟨⟨b, List.mem_cons_of_mem _ hb, List.mem_singleton.mpr rfl⟩,
          ⟨b2, List.mem_cons_self, ?_⟩⟩
  intro h
  exact hne (List.mem_singleton.mp h)
