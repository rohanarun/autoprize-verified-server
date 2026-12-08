-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #25)

import Spec

private theorem foldl_step_valid (segs acc : List String)
    (hacc : ∀ s ∈ acc, s ≠ "" ∧ s ≠ "." ∧ s ≠ "..") :
    ∀ s ∈ segs.foldl Autoprize.step acc, s ≠ "" ∧ s ≠ "." ∧ s ≠ ".." := by
  induction segs generalizing acc with
  | nil => exact hacc
  | cons x xs ih =>
    simp only [List.foldl_cons]
    apply ih
    intro s hs
    unfold Autoprize.step at hs
    split at hs
    · exact hacc s hs
    · split at hs
      · exact hacc s (List.mem_of_mem_drop hs)
      · rcases List.mem_cons.mp hs with rfl | hmem
        · next h1 h2 =>
          exact ⟨fun h => h1 (Or.inl h), fun h => h1 (Or.inr h), h2⟩
        · exact hacc s hmem

private theorem normalize_valid (segs : List String) :
    ∀ s ∈ Autoprize.normalize segs, s ≠ "" ∧ s ≠ "." ∧ s ≠ ".." := by
  intro s hs
  unfold Autoprize.normalize at hs
  rw [List.mem_reverse] at hs
  exact foldl_step_valid segs [] (fun _ h => nomatch h) s hs

private theorem foldl_step_of_valid (l acc : List String)
    (hl : ∀ s ∈ l, s ≠ "" ∧ s ≠ "." ∧ s ≠ "..") :
    l.foldl Autoprize.step acc = l.reverse ++ acc := by
  induction l generalizing acc with
  | nil => simp
  | cons x xs ih =>
    have hx := hl x (List.mem_cons_self ..)
    have hstep : Autoprize.step acc x = x :: acc := by
      unfold Autoprize.step
      simp [hx.1, hx.2.1, hx.2.2]
    simp only [List.foldl_cons, hstep, List.reverse_cons, List.append_assoc, List.cons_append,
      List.nil_append]
    exact ih (x :: acc) (fun s hs => hl s (List.mem_cons_of_mem x hs))

private theorem foldl_normalize (a : List String) :
    (Autoprize.normalize a).foldl Autoprize.step [] = a.foldl Autoprize.step [] := by
  rw [foldl_step_of_valid _ _ (normalize_valid a)]
  simp [Autoprize.normalize]

theorem solution : Autoprize.Statement := by
  refine ⟨normalize_valid, ?_, ?_⟩
  · intro segs
    show ((Autoprize.normalize segs).foldl Autoprize.step []).reverse = Autoprize.normalize segs
    rw [foldl_normalize]
    rfl
  · intro a b
    unfold Autoprize.normalize
    rw [List.foldl_append, List.foldl_append]
    have h := foldl_normalize a
    unfold Autoprize.normalize at h
    rw [h]
