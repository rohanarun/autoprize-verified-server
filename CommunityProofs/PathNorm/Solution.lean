-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #309)
-- Auto-wired verbatim from specs/HTTP11/http11-uri-path-normalization-confinement/Solution.lean (sha256:2f300085b914f7ba)

import CommunityProofs.PathNorm.Spec

namespace Community.PathNorm

open Autoprize

theorem fold_clean : ∀ (segs acc : List Nat), 0 ∉ acc → 1 ∉ acc →
    0 ∉ segs.foldl stepSeg acc ∧ 1 ∉ segs.foldl stepSeg acc := by
  intro segs
  induction segs with
  | nil => intro acc h0 h1; exact ⟨h0, h1⟩
  | cons s segs ih =>
    intro acc h0 h1
    simp only [List.foldl_cons]
    apply ih
    · unfold stepSeg
      by_cases hs0 : s = 0
      · rw [if_pos hs0]; exact h0
      · by_cases hs1 : s = 1
        · rw [if_neg hs0, if_pos hs1]; exact fun h => h0 (List.mem_of_mem_tail h)
        · rw [if_neg hs0, if_neg hs1]
          intro h
          rcases List.mem_cons.mp h with e | e
          · exact hs0 e.symm
          · exact h0 e
    · unfold stepSeg
      by_cases hs0 : s = 0
      · rw [if_pos hs0]; exact h1
      · by_cases hs1 : s = 1
        · rw [if_neg hs0, if_pos hs1]; exact fun h => h1 (List.mem_of_mem_tail h)
        · rw [if_neg hs0, if_neg hs1]
          intro h
          rcases List.mem_cons.mp h with e | e
          · exact hs1 e.symm
          · exact h1 e

theorem fold_len : ∀ (segs acc : List Nat),
    (segs.foldl stepSeg acc).length ≤ acc.length + segs.length := by
  intro segs
  induction segs with
  | nil => intro acc; simp
  | cons s segs ih =>
    intro acc
    simp only [List.foldl_cons, List.length_cons]
    have := ih (stepSeg acc s)
    have hs : (stepSeg acc s).length ≤ acc.length + 1 := by
      unfold stepSeg
      split
      · omega
      · split
        · simp; omega
        · simp
    omega

theorem fold_id : ∀ (l acc : List Nat), (∀ x ∈ l, x ≠ 0 ∧ x ≠ 1) →
    l.foldl stepSeg acc = l.reverse ++ acc := by
  intro l
  induction l with
  | nil => intros; simp
  | cons x l ih =>
    intro acc h
    have ⟨h0, h1⟩ := h x (by simp)
    simp only [List.foldl_cons]
    have e : stepSeg acc x = x :: acc := by simp [stepSeg, h0, h1]
    rw [e, ih (x :: acc) (fun y hy => h y (by simp [hy]))]
    simp

theorem norm_clean (segs : List Nat) : 0 ∉ normalizePath segs ∧ 1 ∉ normalizePath segs := by
  have ⟨a, b⟩ := fold_clean segs [] (by simp) (by simp)
  unfold normalizePath
  exact ⟨fun h => a (List.mem_reverse.mp h), fun h => b (List.mem_reverse.mp h)⟩

theorem solution : Autoprize.Statement := by
  refine ⟨norm_clean, ?_, ?_⟩
  · intro segs
    unfold normalizePath
    have := fold_len segs []
    simp at this ⊢
    exact this
  · intro segs
    have ⟨a, b⟩ := norm_clean segs
    have h : ∀ x ∈ normalizePath segs, x ≠ 0 ∧ x ≠ 1 := by
      intro x hx
      exact ⟨fun e => a (e ▸ hx), fun e => b (e ▸ hx)⟩
    have key : ∀ l : List Nat, (∀ x ∈ l, x ≠ 0 ∧ x ≠ 1) → normalizePath l = l := by
      intro l hl
      unfold normalizePath
      rw [fold_id _ [] hl]
      simp
    exact key _ h

end Community.PathNorm
