-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1102)

import Spec

namespace Autoprize

def BufInv (total : Nat) (s : BufPool) : Prop :=
  s.freeBufs + s.tlsBufs + s.httpBufs + s.writeBufs = total

theorem buf_step (total : Nat) (s s' : BufPool) (op : BufOp)
    (h : stepBuf s op = s') (ih : BufInv total s) : BufInv total s' := by
  cases op with
  | allocTls =>
      by_cases hf : 0 < s.freeBufs
      · rw [stepBuf, if_pos hf] at h
        rw [← h]
        dsimp only [BufInv] at ih ⊢
        omega
      · rw [stepBuf, if_neg hf] at h
        rw [← h]
        exact ih
  | tlsToHttp =>
      by_cases hf : 0 < s.tlsBufs
      · rw [stepBuf, if_pos hf] at h
        rw [← h]
        dsimp only [BufInv] at ih ⊢
        omega
      · rw [stepBuf, if_neg hf] at h
        rw [← h]
        exact ih
  | tlsDrop =>
      by_cases hf : 0 < s.tlsBufs
      · rw [stepBuf, if_pos hf] at h
        rw [← h]
        dsimp only [BufInv] at ih ⊢
        omega
      · rw [stepBuf, if_neg hf] at h
        rw [← h]
        exact ih
  | httpToWrite =>
      by_cases hf : 0 < s.httpBufs
      · rw [stepBuf, if_pos hf] at h
        rw [← h]
        dsimp only [BufInv] at ih ⊢
        omega
      · rw [stepBuf, if_neg hf] at h
        rw [← h]
        exact ih
  | httpDrop =>
      by_cases hf : 0 < s.httpBufs
      · rw [stepBuf, if_pos hf] at h
        rw [← h]
        dsimp only [BufInv] at ih ⊢
        omega
      · rw [stepBuf, if_neg hf] at h
        rw [← h]
        exact ih
  | writeDone =>
      by_cases hf : 0 < s.writeBufs
      · rw [stepBuf, if_pos hf] at h
        rw [← h]
        dsimp only [BufInv] at ih ⊢
        omega
      · rw [stepBuf, if_neg hf] at h
        rw [← h]
        exact ih

theorem buf_fold (total : Nat) (ops : List BufOp) (s : BufPool) (h : BufInv total s) :
    BufInv total (ops.foldl stepBuf s) := by
  induction ops generalizing s with
  | nil => exact h
  | cons op rest ih =>
      rw [List.foldl_cons]
      exact ih (stepBuf s op) (buf_step total s (stepBuf s op) op rfl h)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro total ops
  dsimp only
  exact Autoprize.buf_fold total ops _ (by dsimp only [Autoprize.BufInv]; omega)
