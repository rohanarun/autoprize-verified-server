-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #310)

import Spec
open Autoprize

theorem cs_ok (r : CachedResp) (h : cacheableShared r = true) :
    r.isPrivate = false ∧ r.isNoStore = false ∧ (r.hadAuthReq = true → r.isPublic = true) := by
  rcases r with ⟨k, a, b, c, d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [cacheableShared]

theorem solution : Autoprize.Statement := by
  intro cache h
  induction h with
  | base => simp
  | step _ hs ih =>
    cases hs with
    | maybeStore r =>
      split
      · rename_i hc
        intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact cs_ok _ hc
        · exact ih x hx
      · exact ih
    | evict r =>
      intro x hx
      exact ih x (List.mem_cons_of_mem _ hx)
