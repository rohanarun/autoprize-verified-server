-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1124)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro chunks
  induction chunks with
  | nil => intro _; rfl
  | cons c cs ih =>
    intro h
    have hc : c ≠ [] := h c (by simp)
    have ih' := ih (fun d hd => h d (by simp [hd]))
    have hlen : c.length ≠ 0 := fun e => hc (List.eq_nil_of_length_eq_zero e)
    simp [encodeChunks, decodeChunks, hlen, ih']
