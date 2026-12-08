-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #91)

import Spec

open Autoprize

private theorem sortedCons (x : Entry) (xs : SSTable) :
    strictlySorted (x::xs) ↔ (∀ y ∈ xs, x.1 < y.1) ∧ strictlySorted xs := by
  induction xs generalizing x with
  | nil => simp [strictlySorted]
  | cons y ys ih =>
    rcases x with ⟨k,v⟩
    rcases y with ⟨j,w⟩
    rw [strictlySorted]
    constructor
    · intro ⟨lt, sorted⟩
      refine ⟨?_,sorted⟩
      intro z hz
      rcases List.mem_cons.mp hz with rfl | tail
      · exact lt
      · exact Nat.lt_trans lt (((ih (j,w)).mp sorted).1 z tail)
    · intro ⟨all,sorted⟩; exact ⟨all (j,w) (by simp),sorted⟩

private theorem absent (xs : SSTable) (k : Nat) (h : ∀ e ∈ xs, k < e.1) :
    lookupTable xs k = none := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    obtain ⟨a,v⟩ := x
    have ne : a ≠ k := Nat.ne_of_gt (h (a,v) (by simp))
    simp [lookupTable,ne,ih (fun e he => h e (by simp [he]))]

private theorem mergeMem (u l : SSTable) (e : Entry) (h : e ∈ compactTwo u l) : e ∈ u ∨ e ∈ l := by
  induction u,l using compactTwo.induct with
  | case1 l => exact Or.inr (by simpa [compactTwo] using h)
  | case2 u _ => cases u <;> simp_all [compactTwo]
  | case3 ku vu us kl vl ls lt ih =>
    rw [compactTwo,ite_eq_left lt] at h
    rcases List.mem_cons.mp h with rfl | hr
    · simp
    · rcases ih hr with a|b <;> simp [*]
  | case4 ku vu us kl vl ls nlt lt ih =>
    rw [compactTwo,ite_eq_right nlt,ite_eq_left lt] at h
    rcases List.mem_cons.mp h with rfl | hr
    · simp
    · rcases ih hr with a|b <;> simp [*]
  | case5 ku vu us kl vl ls nlt ngt ih =>
    rw [compactTwo,ite_eq_right nlt,ite_eq_right ngt] at h
    rcases List.mem_cons.mp h with rfl | hr
    · simp
    · rcases ih hr with a|b <;> simp [*]

private theorem mergeSorted (u l : SSTable) (hu : strictlySorted u) (hl : strictlySorted l) :
    strictlySorted (compactTwo u l) := by
  induction u,l using compactTwo.induct with
  | case1 l => simpa [compactTwo] using hl
  | case2 u _ => cases u <;> simpa [compactTwo] using hu
  | case3 ku vu us kl vl ls lt ih =>
    rw [compactTwo,ite_eq_left lt,sortedCons]
    obtain ⟨upper,su⟩ := (sortedCons _ _).mp hu
    obtain ⟨lower,_⟩ := (sortedCons _ _).mp hl
    refine ⟨?_,ih su hl⟩
    intro e he
    rcases mergeMem _ _ _ he with a | b
    · exact upper _ a
    · rcases List.mem_cons.mp b with rfl | hb
      · exact lt
      · exact Nat.lt_trans lt (lower _ hb)
  | case4 ku vu us kl vl ls nlt lt ih =>
    rw [compactTwo,ite_eq_right nlt,ite_eq_left lt,sortedCons]
    obtain ⟨lower,sl⟩ := (sortedCons _ _).mp hl
    obtain ⟨upper,_⟩ := (sortedCons _ _).mp hu
    refine ⟨?_,ih hu sl⟩
    intro e he
    rcases mergeMem _ _ _ he with a | b
    · rcases List.mem_cons.mp a with rfl | ha
      · exact lt
      · exact Nat.lt_trans lt (upper _ ha)
    · exact lower _ b
  | case5 ku vu us kl vl ls nlt ngt ih =>
    have eq : ku=kl := by omega
    subst kl
    rw [compactTwo,ite_eq_right nlt,ite_eq_right ngt,sortedCons]
    obtain ⟨upper,su⟩ := (sortedCons _ _).mp hu
    obtain ⟨lower,sl⟩ := (sortedCons _ _).mp hl
    exact ⟨fun e he => (mergeMem _ _ _ he).elim (upper e) (lower e),ih su sl⟩

private theorem mergeLook (u l : SSTable) (hu : strictlySorted u) (hl : strictlySorted l) (k : Nat) :
    lookupTable (compactTwo u l) k = (lookupTable u k).orElse (fun _ => lookupTable l k) := by
  induction u,l using compactTwo.induct with
  | case1 l => simp [compactTwo,lookupTable]
  | case2 u _ => cases u <;> simp [compactTwo,lookupTable]
  | case3 ku vu us kl vl ls lt ih =>
    rw [compactTwo,ite_eq_left lt]
    by_cases eq : ku=k <;> simp [lookupTable,eq,ih ((sortedCons _ _).mp hu).2 hl]
  | case4 ku vu us kl vl ls nlt lt ih =>
    rw [compactTwo,ite_eq_right nlt,ite_eq_left lt]
    by_cases eq : kl=k
    · subst k
      have below : ∀ e ∈ (ku,vu)::us, kl < e.1 := by
        intro e mem
        rcases List.mem_cons.mp mem with rfl|tail
        · exact lt
        · exact Nat.lt_trans lt (((sortedCons _ _).mp hu).1 _ tail)
      rw [absent _ _ below]
      simp [lookupTable]
    · simp only [lookupTable,ite_eq_right eq]
      rw [ih hu ((sortedCons _ _).mp hl).2]
      rfl
  | case5 ku vu us kl vl ls nlt ngt ih =>
    have eq : ku=kl := by omega
    subst kl
    rw [compactTwo,ite_eq_right nlt,ite_eq_right ngt]
    by_cases he : ku=k <;> simp [lookupTable,he,ih ((sortedCons _ _).mp hu).2 ((sortedCons _ _).mp hl).2]

theorem solution : Autoprize.Statement := by
  refine ⟨mergeSorted,?_⟩
  intro levels h
  induction levels with
  | nil => exact ⟨by trivial,fun _ => rfl⟩
  | cons t ts ih =>
    obtain ⟨sort,eq⟩ := ih (fun a ha => h a (by simp [ha]))
    have st := h t (by simp)
    refine ⟨mergeSorted _ _ st sort,?_⟩
    intro k
    simp only [compactAll,lsmGet, mergeLook t (compactAll ts) st sort k]
    cases ht : lookupTable t k with
    | some v => rfl
    | none => exact eq k
