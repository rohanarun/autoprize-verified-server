-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1037)

import Spec

namespace Autoprize

theorem step_maxMem (maxMem : Nat) (s : BpState) (op : BpOp) (hm : s.maxMem = maxMem) :
    (stepBp s op).maxMem = maxMem := by
  cases op with
  | enqueue b =>
      simp only [stepBp]
      by_cases hc : s.queuedMem + s.activeMem + b ≤ s.maxMem
      · rw [if_pos hc]; exact hm
      · rw [if_neg hc]; exact hm
  | dispatch b =>
      simp only [stepBp]
      by_cases hc : b ≤ s.queuedMem
      · rw [if_pos hc]; exact hm
      · rw [if_neg hc]; exact hm
  | finish b =>
      simp only [stepBp]
      by_cases hc : b ≤ s.activeMem
      · rw [if_pos hc]; exact hm
      · rw [if_neg hc]; exact hm

theorem step_all (maxMem : Nat) (s : BpState) (op : BpOp)
    (hm : s.maxMem = maxMem) (h : s.queuedMem + s.activeMem ≤ maxMem) :
    (stepBp s op).queuedMem + (stepBp s op).activeMem ≤ maxMem := by
  cases op with
  | enqueue b =>
      simp only [stepBp]
      by_cases hc : s.queuedMem + s.activeMem + b ≤ s.maxMem
      · rw [if_pos hc]
        show s.queuedMem + b + s.activeMem ≤ maxMem
        omega
      · rw [if_neg hc]
        exact h
  | dispatch b =>
      simp only [stepBp]
      by_cases hc : b ≤ s.queuedMem
      · rw [if_pos hc]
        show s.queuedMem - b + (s.activeMem + b) ≤ maxMem
        omega
      · rw [if_neg hc]
        exact h
  | finish b =>
      simp only [stepBp]
      by_cases hc : b ≤ s.activeMem
      · rw [if_pos hc]
        show s.queuedMem + (s.activeMem - b) ≤ maxMem
        omega
      · rw [if_neg hc]
        exact h

theorem fold_inv (maxMem : Nat) (ops : List BpOp) (s : BpState)
    (hm : s.maxMem = maxMem) (h : s.queuedMem + s.activeMem ≤ maxMem) :
    (ops.foldl stepBp s).queuedMem + (ops.foldl stepBp s).activeMem ≤ maxMem := by
  induction ops generalizing s with
  | nil => exact h
  | cons op rest ih =>
      exact ih (stepBp s op) (step_maxMem maxMem s op hm) (step_all maxMem s op hm h)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro maxMem ops
  dsimp only [Autoprize.runBp]
  exact Autoprize.fold_inv maxMem ops { maxMem := maxMem, queuedMem := 0, activeMem := 0 }
    rfl (Nat.zero_le maxMem)
