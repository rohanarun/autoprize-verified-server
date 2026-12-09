-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1058)

import Spec

namespace Autoprize

theorem update_ok (W : Nat) (w : ReplayWin) (seq : Nat) (hW : 0 < W)
    (hacc : canAccept W w seq = true)
    (hinv : ∀ s ∈ w.seen, s ≤ w.maxSeq ∧ w.maxSeq < s + W) :
    ∀ s ∈ (updateWin W w seq).seen,
      s ≤ (updateWin W w seq).maxSeq ∧ (updateWin W w seq).maxSeq < s + W := by
  cases hi : w.initialized
  · have he : updateWin W w seq =
        { initialized := true, maxSeq := seq, seen := [seq] } := by simp [updateWin, hi]
    rw [he]
    change ∀ x ∈ [seq], x ≤ seq ∧ seq < x + W
    intro s hs
    simp only [List.mem_singleton] at hs
    subst hs
    exact ⟨Nat.le_refl _, by omega⟩
  · by_cases hm : w.maxSeq < seq
    · have he : updateWin W w seq =
          { initialized := true, maxSeq := seq,
            seen := seq :: w.seen.filter (fun s => seq < s + W) } := by simp [updateWin, hi, hm]
      rw [he]
      change ∀ x ∈ (seq :: w.seen.filter (fun s => seq < s + W)), x ≤ seq ∧ seq < x + W
      intro s hs
      simp only [List.mem_cons, List.mem_filter] at hs
      rcases hs with rfl | ⟨hsw, hf⟩
      · exact ⟨Nat.le_refl _, by omega⟩
      · obtain ⟨h1, h2⟩ := hinv s hsw
        exact ⟨by omega, of_decide_eq_true hf⟩
    · have hsub : canAccept W w seq = ((w.maxSeq < seq + W) && !w.seen.contains seq) := by
        simp [canAccept, hi, hm]
      rw [hsub] at hacc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hacc
      obtain ⟨hlt, -⟩ := hacc
      have he : updateWin W w seq =
          { initialized := true, maxSeq := w.maxSeq, seen := seq :: w.seen } := by
        simp [updateWin, hi, hm]
      rw [he]
      change ∀ x ∈ (seq :: w.seen), x ≤ w.maxSeq ∧ w.maxSeq < x + W
      intro s hs
      simp only [List.mem_cons] at hs
      rcases hs with rfl | hsw
      · exact ⟨by omega, hlt⟩
      · exact hinv s hsw

end Autoprize

theorem solution : Autoprize.Statement := by
  intro W w hW hreach
  induction hreach with
  | init =>
    intro s hs
    simp at hs
  | accept seq hr hacc ih =>
    exact Autoprize.update_ok W _ seq hW hacc ih
