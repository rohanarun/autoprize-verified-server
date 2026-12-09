-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1059)

import Spec

namespace Autoprize

def Inv (s : RefreshFamily) : Prop :=
  (∀ t ∈ s.spent, t < s.curTok) ∧
  (∀ t ∈ s.issued, t ≤ s.curTok) ∧
  s.curTok ∉ s.spent ∧
  s.issued.Nodup ∧
  (s.familyRevoked = true → ∀ s', ¬ Step s s')

theorem no_step_of_revoked (s s' : RefreshFamily) (h : s.familyRevoked = true) (hs : Step s s') :
    False := by
  cases hs with
  | rotateOk hf => rw [h] at hf; exact absurd hf (by decide)
  | detectReuse tok hf hm => rw [h] at hf; exact absurd hf (by decide)

theorem inv_rotate (s s' : RefreshFamily) (h1 : s'.curTok = s.curTok + 1)
    (h2 : s'.spent = s.curTok :: s.spent) (h3 : s'.issued = (s.curTok + 1) :: s.issued)
    (h4 : s'.familyRevoked = false) (hinv : Inv s) : Inv s' := by
  obtain ⟨i1, i2, i3, i4, i5⟩ := hinv
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro t ht
    rw [h2] at ht
    rw [h1]
    rcases List.mem_cons.mp ht with rfl | ht2
    · exact Nat.lt_succ_self _
    · exact Nat.lt_trans (i1 t ht2) (Nat.lt_succ_self _)
  · intro t ht
    rw [h3] at ht
    rw [h1]
    rcases List.mem_cons.mp ht with rfl | ht2
    · exact Nat.le_refl _
    · exact Nat.le_trans (i2 t ht2) (Nat.le_succ _)
  · intro hc
    rw [h2] at hc
    rw [h1] at hc
    rcases List.mem_cons.mp hc with he | he
    · omega
    · have hlt := i1 _ he
      omega
  · rw [h3, List.nodup_cons]
    exact ⟨fun hh => by have := i2 _ hh; omega, i4⟩
  · intro hh
    rw [h4] at hh
    exact absurd hh (by decide)

theorem inv_reuse (s s' : RefreshFamily) (h1 : s'.curTok = s.curTok) (h2 : s'.spent = s.spent)
    (h3 : s'.issued = s.issued) (h4 : s'.familyRevoked = true) (hinv : Inv s) : Inv s' := by
  obtain ⟨i1, i2, i3, i4, i5⟩ := hinv
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro t ht; rw [h2] at ht; rw [h1]; exact i1 t ht
  · intro t ht; rw [h3] at ht; rw [h1]; exact i2 t ht
  · intro hc; rw [h2] at hc; rw [h1] at hc; exact i3 hc
  · rw [h3]; exact i4
  · intro _ s2 hstep
    exact no_step_of_revoked s' s2 h4 hstep

theorem inv_step (s s' : RefreshFamily) (hstep : Step s s') (hinv : Inv s) : Inv s' := by
  cases hstep with
  | rotateOk hf => exact inv_rotate s _ rfl rfl rfl rfl hinv
  | detectReuse tok hf hm => exact inv_reuse s _ rfl rfl rfl rfl hinv

theorem inv_zero (s : RefreshFamily) (h1 : s.curTok = 0) (h2 : s.spent = []) (h3 : s.issued = [0])
    (h4 : s.familyRevoked = false) : Inv s := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro t ht
    rw [h2] at ht
    exact absurd ht (by simp)
  · intro t ht
    rw [h3] at ht
    rw [h1]
    rcases List.mem_cons.mp ht with rfl | ht2
    · exact Nat.le_refl 0
    · exact absurd ht2 (by simp)
  · intro hc
    rw [h2] at hc
    exact absurd hc (by simp)
  · rw [h3]
    exact (by decide)
  · intro hh
    rw [h4] at hh
    exact absurd hh (by decide)

theorem inv_reach (s : RefreshFamily) (h : Reachable s) : Inv s := by
  induction h with
  | base => exact inv_zero _ rfl rfl rfl rfl
  | step hs hstep ih => exact inv_step _ _ hstep ih

end Autoprize

theorem solution : Autoprize.Statement := by
  intro s h
  exact Autoprize.inv_reach s h
