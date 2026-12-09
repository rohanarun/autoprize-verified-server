-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1156)

import Spec
open Autoprize

def HeadGt (h : Nat) : List SstFile → Prop
  | [] => True
  | b :: _ => h < b.lo

theorem vr_cons (a : SstFile) (l : List SstFile) :
    ValidRanges (a :: l) ↔ a.lo ≤ a.hi ∧ HeadGt a.hi l ∧ ValidRanges l := by
  cases l with
  | nil => simp [ValidRanges, HeadGt]
  | cons b r => exact Iff.rfl

theorem valid_append (f : SstFile) (hf : f.lo ≤ f.hi) : ∀ l : List SstFile, ValidRanges l →
    (∀ g, g ∈ l → g.hi < f.lo) → ValidRanges (l ++ [f]) := by
  intro l
  induction l with
  | nil => intro _ _; exact hf
  | cons a rest ih =>
    intro hv hall
    cases rest with
    | nil => exact ⟨hv, hall a (by simp), hf⟩
    | cons b r =>
      obtain ⟨h1, h2, h3⟩ := hv
      exact ⟨h1, h2, ih h3 (fun g hg => hall g (List.mem_cons_of_mem _ hg))⟩

theorem merge_ok : ∀ (n : Nat) (l : List SstFile), ValidRanges l →
    ValidRanges (mergeAdjacent n l) ∧ (∀ h, HeadGt h l → HeadGt h (mergeAdjacent n l)) ∧
    (mergeAdjacent n l).length ≤ l.length := by
  intro n
  induction n with
  | zero =>
    intro l hv
    match l, hv with
    | [], hv => exact ⟨hv, fun _ h => h, Nat.le_refl _⟩
    | [a], hv => exact ⟨hv, fun _ h => h, Nat.le_refl _⟩
    | a :: b :: rest, hv =>
      have e : mergeAdjacent 0 (a :: b :: rest) = ⟨a.lo, b.hi⟩ :: rest := rfl
      rw [e]
      obtain ⟨ha1, ha2, hb⟩ := (vr_cons a (b :: rest)).mp hv
      obtain ⟨hb1, hb2, hr⟩ := (vr_cons b rest).mp hb
      simp only [HeadGt] at ha2
      refine ⟨(vr_cons _ rest).mpr ⟨by dsimp only; omega, hb2, hr⟩, fun h hh => hh, by simp⟩
  | succ n ih =>
    intro l hv
    match l, hv with
    | [], hv => exact ⟨hv, fun _ h => h, Nat.le_refl _⟩
    | a :: rest, hv =>
      have e : mergeAdjacent (n + 1) (a :: rest) = a :: mergeAdjacent n rest := rfl
      rw [e]
      obtain ⟨ha1, ha2, hr⟩ := (vr_cons a rest).mp hv
      obtain ⟨m1, m2, m3⟩ := ih rest hr
      refine ⟨(vr_cons a _).mpr ⟨ha1, m2 _ ha2, m1⟩, fun h hh => hh, ?_⟩
      simp only [List.length_cons]
      omega

def P (m : Manifest) : Prop := ValidRanges m.files ∧ m.files.length ≤ m.version

theorem step_P (m m' : Manifest) (st : ManifestStep m m') (h : P m) : P m' := by
  obtain ⟨h1, h2⟩ := h
  cases st with
  | appendRight f hValid hAfter =>
    refine ⟨valid_append f hValid _ h1 hAfter, ?_⟩
    dsimp only
    simp only [List.length_append, List.length_cons, List.length_nil]
    omega
  | compactPair idx =>
    have ⟨a, _, c⟩ := merge_ok idx m.files h1
    refine ⟨a, ?_⟩
    dsimp only
    omega

theorem reach_P : ∀ m1 m3, ManifestReach m1 m3 → P m1 → P m3 := by
  intro m1 m3 h
  induction h with
  | refl => exact id
  | step _ st ih => intro hp; exact step_P _ _ st (ih hp)

theorem solution : Autoprize.Statement := by
  intro m h
  exact reach_P _ m h ⟨trivial, Nat.le_refl _⟩
