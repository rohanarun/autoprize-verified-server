-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #765)

import Spec
open Autoprize

theorem close_req_forces (v : HttpVer) (rc rka ska : Bool) :
    shouldPersist v true rc rka ska = false := by
  cases v <;> cases rc <;> cases rka <;> cases ska <;> first | rfl | decide | simp [shouldPersist]

theorem close_resp_forces (v : HttpVer) (qc rka ska : Bool) :
    shouldPersist v qc true rka ska = false := by
  cases v <;> cases qc <;> cases rka <;> cases ska <;> first | rfl | decide | simp [shouldPersist]

theorem v11_persists (rka ska : Bool) :
    shouldPersist HttpVer.v11 false false rka ska = true := by
  cases rka <;> cases ska <;> first | rfl | decide | simp [shouldPersist]

theorem v10_no_keepalive :
    shouldPersist HttpVer.v10 false false false false = false := by
  first | rfl | decide | simp [shouldPersist]

theorem solution : Statement :=
  ⟨close_req_forces, close_resp_forces, v11_persists, v10_no_keepalive⟩
