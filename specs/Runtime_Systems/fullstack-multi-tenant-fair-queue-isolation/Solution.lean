-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1076)

import Spec

namespace Autoprize

theorem fq_caps (s : FqState) (op : FqOp) :
    (stepFq s op).capA = s.capA ∧ (stepFq s op).capB = s.capB := by
  cases op <;> simp only [Autoprize.stepFq] <;> split <;> simp

theorem fq_step (s : FqState) (op : FqOp) (h1 : s.qA ≤ s.capA) (h2 : s.qB ≤ s.capB) :
    (stepFq s op).qA ≤ s.capA ∧ (stepFq s op).qB ≤ s.capB := by
  cases op with
  | enqA =>
    by_cases hc : s.qA < s.capA
    · have hstep : stepFq s .enqA = { s with qA := s.qA + 1 } := by
        simp only [Autoprize.stepFq, if_pos hc]
      rw [hstep]
      show s.qA + 1 ≤ s.capA ∧ s.qB ≤ s.capB
      exact ⟨by omega, h2⟩
    · have hstep : stepFq s .enqA = s := by
        simp only [Autoprize.stepFq, if_neg hc]
      rw [hstep]
      exact ⟨h1, h2⟩
  | deqA =>
    by_cases hc : 0 < s.qA
    · have hstep : stepFq s .deqA = { s with qA := s.qA - 1 } := by
        simp only [Autoprize.stepFq, if_pos hc]
      rw [hstep]
      show s.qA - 1 ≤ s.capA ∧ s.qB ≤ s.capB
      exact ⟨by omega, h2⟩
    · have hstep : stepFq s .deqA = s := by
        simp only [Autoprize.stepFq, if_neg hc]
      rw [hstep]
      exact ⟨h1, h2⟩
  | enqB =>
    by_cases hc : s.qB < s.capB
    · have hstep : stepFq s .enqB = { s with qB := s.qB + 1 } := by
        simp only [Autoprize.stepFq, if_pos hc]
      rw [hstep]
      show s.qA ≤ s.capA ∧ s.qB + 1 ≤ s.capB
      exact ⟨h1, by omega⟩
    · have hstep : stepFq s .enqB = s := by
        simp only [Autoprize.stepFq, if_neg hc]
      rw [hstep]
      exact ⟨h1, h2⟩
  | deqB =>
    by_cases hc : 0 < s.qB
    · have hstep : stepFq s .deqB = { s with qB := s.qB - 1 } := by
        simp only [Autoprize.stepFq, if_pos hc]
      rw [hstep]
      show s.qA ≤ s.capA ∧ s.qB - 1 ≤ s.capB
      exact ⟨h1, by omega⟩
    · have hstep : stepFq s .deqB = s := by
        simp only [Autoprize.stepFq, if_neg hc]
      rw [hstep]
      exact ⟨h1, h2⟩

theorem fq_fold (ops : List FqOp) (s : FqState) (h1 : s.qA ≤ s.capA) (h2 : s.qB ≤ s.capB) :
    (runFq ops s).qA ≤ s.capA ∧ (runFq ops s).qB ≤ s.capB := by
  induction ops generalizing s with
  | nil => exact ⟨h1, h2⟩
  | cons op rest ih =>
    simp only [Autoprize.runFq, List.foldl_cons]
    obtain ⟨k1, k2⟩ := fq_step s op h1 h2
    obtain ⟨c1, c2⟩ := fq_caps s op
    rw [← c1] at k1 ⊢
    rw [← c2] at k2 ⊢
    exact ih _ k1 k2

theorem fq_onlyA (s : FqState) : ∀ (ops : List FqOp), isOnlyA ops → (runFq ops s).qB = s.qB
  | [], _ => rfl
  | .enqA :: rest, h => by
    by_cases hc : s.qA < s.capA
    · have hstep : stepFq s .enqA = { s with qA := s.qA + 1 } := by
        simp only [Autoprize.stepFq, if_pos hc]
      simp only [Autoprize.runFq, List.foldl_cons, hstep]
      show (runFq rest { s with qA := s.qA + 1 }).qB = s.qB
      rw [fq_onlyA _ rest h]
    · have hstep : stepFq s .enqA = s := by
        simp only [Autoprize.stepFq, if_neg hc]
      simp only [Autoprize.runFq, List.foldl_cons, hstep]
      exact fq_onlyA _ rest h
  | .deqA :: rest, h => by
    by_cases hc : 0 < s.qA
    · have hstep : stepFq s .deqA = { s with qA := s.qA - 1 } := by
        simp only [Autoprize.stepFq, if_pos hc]
      simp only [Autoprize.runFq, List.foldl_cons, hstep]
      show (runFq rest { s with qA := s.qA - 1 }).qB = s.qB
      rw [fq_onlyA _ rest h]
    · have hstep : stepFq s .deqA = s := by
        simp only [Autoprize.stepFq, if_neg hc]
      simp only [Autoprize.runFq, List.foldl_cons, hstep]
      exact fq_onlyA _ rest h
  | .enqB :: rest, h => by
    simp only [Autoprize.isOnlyA] at h
  | .deqB :: rest, h => by
    simp only [Autoprize.isOnlyA] at h

end Autoprize

theorem solution : Autoprize.Statement := by
  refine ⟨?_, ?_⟩
  · intro capA capB ops
    dsimp only
    exact Autoprize.fq_fold ops { capA := capA, capB := capB, qA := 0, qB := 0 }
      (Nat.zero_le _) (Nat.zero_le _)
  · intro s ops h
    exact Autoprize.fq_onlyA s ops h
