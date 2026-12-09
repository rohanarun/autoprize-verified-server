-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1055)

import Spec

namespace Autoprize

theorem noDups_filter (p : Nat → Bool) :
    ∀ {l : List Nat}, noDupsProp l → noDupsProp (l.filter p)
  | [], _ => trivial
  | x :: xs, h => by
      have hx : x ∉ xs := h.1
      have hxs : noDupsProp xs := h.2
      by_cases hp : p x = true
      · simp only [List.filter_cons, hp]
        exact ⟨fun hm => hx (List.mem_filter.mp hm).1, noDups_filter p hxs⟩
      · simp only [List.filter_cons, hp]
        exact noDups_filter p hxs

/-- The history that `seen.filter` throws away: a logged sequence is either still
visible in `seen`, or its window has closed for good (`s + W ≤ maxSeq`, and
`maxSeq` never decreases).  `hb` is what makes an old sequence invisible to a
re-acceptance at a higher `maxSeq`, and `hsb` is what makes the new sequence
absent from the window it is inserted into. -/
def WinInv (W : Nat) (w : TrackedWin) : Prop :=
  noDupsProp w.acceptedLog ∧
  noDupsProp w.seen ∧
  (∀ s, s ∈ w.seen → s ≤ w.maxSeq) ∧
  (∀ s, s ∈ w.acceptedLog → s ≤ w.maxSeq) ∧
  (∀ s, s ∈ w.acceptedLog → s ∈ w.seen ∨ s + W ≤ w.maxSeq)

theorem win_init (W : Nat) :
    WinInv W { initialized := false, maxSeq := 0, seen := [], acceptedLog := [] } := by
  refine ⟨trivial, trivial, ?_, ?_, ?_⟩
  · intro s hmem
    simp at hmem
  · intro s hmem
    simp at hmem
  · intro s hmem
    simp at hmem

theorem win_step (W : Nat) (hW : 0 < W) (w : TrackedWin) (seq : Nat)
    (hi : WinInv W w) (hcan : canAcceptT W w seq = true) :
    WinInv W (updateWinT W w seq) := by
  obtain ⟨hl, hs, hsb, hlb, hold⟩ := hi
  obtain ⟨init, maxS, seen, log⟩ := w
  cases init with
  | false =>
      simp only [canAcceptT, updateWinT, Bool.not_false, reduceIte] at hcan ⊢
      change noDupsProp log at hl
      change noDupsProp seen at hs
      change (∀ s, s ∈ seen → s ≤ maxS) at hsb
      change (∀ s, s ∈ log → s ≤ maxS) at hlb
      change (∀ s, s ∈ log → s ∈ seen ∨ s + W ≤ maxS) at hold
      refine ⟨?_, ?_, ?_, ?_, ?_⟩
      · exact ⟨by simp, trivial⟩
      · exact ⟨by simp, trivial⟩
      · change ∀ s, s ∈ ([seq] : List Nat) → s ≤ seq
        intro s hmem
        have hs' : s = seq := by simpa using hmem
        omega
      · change ∀ s, s ∈ ([seq] : List Nat) → s ≤ seq
        intro s hmem
        have hs' : s = seq := by simpa using hmem
        omega
      · change ∀ s, s ∈ ([seq] : List Nat) → s ∈ ([seq] : List Nat) ∨ s + W ≤ seq
        intro s hmem
        left
        have hs' : s = seq := by simpa using hmem
        rw [hs']
        exact List.mem_cons.mpr (Or.inl rfl)
  | true =>
      simp only [canAcceptT, updateWinT, Bool.not_true] at hcan ⊢
      change noDupsProp log at hl
      change noDupsProp seen at hs
      change (∀ s, s ∈ seen → s ≤ maxS) at hsb
      change (∀ s, s ∈ log → s ≤ maxS) at hlb
      change (∀ s, s ∈ log → s ∈ seen ∨ s + W ≤ maxS) at hold
      have hf : ¬((false : Bool) = true) := fun h => Bool.noConfusion h
      rw [if_neg hf] at hcan ⊢
      by_cases hg : seq > maxS
      · rw [if_pos hg] at hcan ⊢
        have hmax : maxS < seq := hg
        have hnotin : seq ∉ seen := by
          intro hm
          have := hsb seq hm
          omega
        refine ⟨?_, ?_, ?_, ?_, ?_⟩
        · change noDupsProp (seq :: log)
          refine ⟨?_, hl⟩
          intro hm
          have := hlb seq hm
          omega
        · change noDupsProp (seq :: seen.filter (fun s => seq < s + W))
          refine ⟨?_, noDups_filter (fun s => seq < s + W) hs⟩
          intro hm
          exact hnotin (List.mem_filter.mp hm).1
        · change ∀ s, s ∈ (seq :: seen.filter (fun s => seq < s + W)) → s ≤ seq
          intro s hmem
          rcases List.mem_cons.mp hmem with heq | hin
          · omega
          · have hseen : s ∈ seen := (List.mem_filter.mp hin).1
            have := hsb s hseen
            omega
        · change ∀ s, s ∈ (seq :: log) → s ≤ seq
          intro s hmem
          rcases List.mem_cons.mp hmem with heq | hin
          · omega
          · have := hlb s hin
            omega
        · change ∀ s, s ∈ (seq :: log) → s ∈ (seq :: seen.filter (fun s => seq < s + W)) ∨ s + W ≤ seq
          intro s hmem
          rcases List.mem_cons.mp hmem with heq | hin
          · left
            rw [heq]
            exact List.mem_cons.mpr (Or.inl rfl)
          · rcases hold s hin with hseen | hw
            · by_cases hkeep : seq < s + W
              · left
                exact List.mem_cons.mpr (Or.inr (by
                  simp only [List.mem_filter, decide_eq_true_eq]
                  exact ⟨hseen, hkeep⟩))
              · right
                omega
            · right
              omega
      · rw [if_neg hg] at hcan ⊢
        have hle : seq ≤ maxS := Nat.le_of_not_lt hg
        simp only [Bool.and_eq_true, Bool.not_eq_true, decide_eq_true_eq] at hcan
        obtain ⟨hwin, hnotin'⟩ := hcan
        have hnotin : seq ∉ seen := by
          intro hm
          have htrue : seen.contains seq = true := List.contains_iff_mem.mpr hm
          rw [htrue] at hnotin'
          exact Bool.noConfusion hnotin'
        refine ⟨?_, ?_, ?_, ?_, ?_⟩
        · change noDupsProp (seq :: log)
          refine ⟨?_, hl⟩
          intro hm
          rcases hold seq hm with hseen | hw
          · exact hnotin hseen
          · omega
        · change noDupsProp (seq :: seen)
          exact ⟨hnotin, hs⟩
        · change ∀ s, s ∈ (seq :: seen) → s ≤ maxS
          intro s hmem
          rcases List.mem_cons.mp hmem with heq | hin
          · omega
          · exact hsb s hin
        · change ∀ s, s ∈ (seq :: log) → s ≤ maxS
          intro s hmem
          rcases List.mem_cons.mp hmem with heq | hin
          · omega
          · exact hlb s hin
        · change ∀ s, s ∈ (seq :: log) → s ∈ (seq :: seen) ∨ s + W ≤ maxS
          intro s hmem
          rcases List.mem_cons.mp hmem with heq | hin
          · left
            rw [heq]
            exact List.mem_cons.mpr (Or.inl rfl)
          · rcases hold s hin with hseen | hw
            · left
              exact List.mem_cons.mpr (Or.inr hseen)
            · right
              exact hw

theorem win_all (W : Nat) (hW : 0 < W) : ∀ {w : TrackedWin}, TrackedReach W w → WinInv W w
  | _, h => by
    induction h with
    | init => exact win_init W
    | accept seq hr hcan ih => exact win_step W hW _ seq ih hcan

end Autoprize

theorem solution : Autoprize.Statement := by
  intro W w hW hr
  exact (Autoprize.win_all W hW hr).1
