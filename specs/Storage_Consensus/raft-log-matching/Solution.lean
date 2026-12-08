-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #32)

import Spec

open Autoprize

namespace RaftLogMatchingProof

structure Invariant (s : State) : Prop where
  logMatch :
    ∀ (n1 n2 i : Nat) (e1 e2 : Entry),
      (s.log n1)[i]? = some e1 →
      (s.log n2)[i]? = some e2 →
      e1.term = e2.term →
      ∀ (j : Nat), j ≤ i → (s.log n1)[j]? = (s.log n2)[j]?
  leaderContains :
    ∀ (t L : Nat),
      s.leader t = some L →
      s.currentTerm L = t →
      ∀ (m i : Nat) (e : Entry),
        (s.log m)[i]? = some e →
        e.term = t →
        (s.log L)[i]? = some e
  entryHasLeader :
    ∀ (m i : Nat) (e : Entry),
      (s.log m)[i]? = some e →
      s.leader e.term ≠ none
  leaderTermLe :
    ∀ (t L : Nat),
      s.leader t = some L →
      t ≤ s.currentTerm L

private theorem getElem?_some_lt {α : Type} {l : List α} {i : Nat} {a : α}
    (h : l[i]? = some a) : i < l.length := by
  match Nat.lt_or_ge i l.length with
  | Or.inl hlt => exact hlt
  | Or.inr hge =>
    rw [List.getElem?_eq_none hge] at h
    cases h

private theorem getElem?_append_singleton_cases {α : Type} {l : List α} {a b : α} {i : Nat}
    (h : (l ++ [a])[i]? = some b) :
    (i < l.length ∧ l[i]? = some b) ∨ (i = l.length ∧ b = a) := by
  have hlt : i < (l ++ [a]).length := getElem?_some_lt h
  simp only [List.length_append, List.length_singleton] at hlt
  by_cases hi : i < l.length
  · left
    refine ⟨hi, ?_⟩
    rwa [List.getElem?_append_left hi] at h
  · right
    have heq : i = l.length := by omega
    subst heq
    refine ⟨rfl, ?_⟩
    rw [List.getElem?_append_right (Nat.le_refl _)] at h
    simp at h
    exact h.symm

private theorem inv_init : Invariant initState where
  logMatch := by
    intro n1 n2 i e1 e2 h1
    simp [initState] at h1
  leaderContains := by
    intro t L hL
    simp [initState] at hL
  entryHasLeader := by
    intro m i e h
    simp [initState] at h
  leaderTermLe := by
    intro t L hL
    simp [initState] at hL

private theorem inv_elect {s : State} (hInv : Invariant s) {t n : Nat}
    (hNoLeader : s.leader t = none) (hTerm : s.currentTerm n < t) :
    Invariant
      { log := s.log
        leader := fun t' => if t' = t then some n else s.leader t'
        currentTerm := fun n' => if n' = n then t else s.currentTerm n' } where
  logMatch := hInv.logMatch
  leaderContains := by
    intro t' L hL hCur m i e hm het
    dsimp only at hL hCur hm ⊢
    by_cases ht : t' = t
    · subst ht
      have hne := hInv.entryHasLeader m i e hm
      rw [het] at hne
      exact False.elim (hne hNoLeader)
    · simp only [ht, ↓reduceIte] at hL
      by_cases hLn : L = n
      · subst hLn
        simp only [↓reduceIte] at hCur
        exact False.elim (ht hCur.symm)
      · simp only [hLn, ↓reduceIte] at hCur
        exact hInv.leaderContains t' L hL hCur m i e hm het
  entryHasLeader := by
    intro m i e hm
    dsimp only at hm ⊢
    by_cases ht : e.term = t
    · simp [ht]
    · simp only [ht, ↓reduceIte]
      exact hInv.entryHasLeader m i e hm
  leaderTermLe := by
    intro t' L hL
    dsimp only at hL ⊢
    by_cases ht : t' = t
    · subst ht
      simp only [↓reduceIte] at hL
      cases hL
      simp
    · simp only [ht, ↓reduceIte] at hL
      have hle := hInv.leaderTermLe t' L hL
      by_cases hLn : L = n
      · subst hLn
        simp only [↓reduceIte]
        omega
      · simp only [hLn, ↓reduceIte]
        exact hle

private theorem inv_leaderAppend {s : State} (hInv : Invariant s) {t n cmd : Nat}
    (hLeader : s.leader t = some n) (hCur : s.currentTerm n = t) :
    Invariant
      { log := fun n' => if n' = n then s.log n ++ [{ term := t, cmd := cmd }] else s.log n'
        leader := s.leader
        currentTerm := s.currentTerm } := by
  let newE : Entry := { term := t, cmd := cmd }
  have hLogCase : ∀ m i e,
      ((if m = n then s.log n ++ [newE] else s.log m)[i]? = some e) →
      (s.log m)[i]? = some e ∨ (m = n ∧ i = (s.log n).length ∧ e = newE) := by
    intro m i e hm
    by_cases hmn : m = n
    · subst hmn
      simp only [↓reduceIte] at hm
      rcases getElem?_append_singleton_cases hm with ⟨_, hOld⟩ | ⟨hi, he⟩
      · exact Or.inl hOld
      · exact Or.inr ⟨rfl, hi, he⟩
    · simp only [hmn, ↓reduceIte] at hm
      exact Or.inl hm
  have hLogPres : ∀ m j, j < (s.log m).length →
      (if m = n then s.log n ++ [newE] else s.log m)[j]? = (s.log m)[j]? := by
    intro m j hj
    by_cases hmn : m = n
    · subst hmn
      simp only [↓reduceIte]
      exact List.getElem?_append_left hj
    · simp only [hmn, ↓reduceIte]
  refine
    { logMatch := ?_
      leaderContains := ?_
      entryHasLeader := ?_
      leaderTermLe := hInv.leaderTermLe }
  · intro n1 n2 i e1 e2 h1 h2 hterm j hj
    dsimp only at h1 h2 ⊢
    rcases hLogCase n1 i e1 h1 with h1Old | ⟨hn1, hi1, he1⟩
    · rcases hLogCase n2 i e2 h2 with h2Old | ⟨hn2, hi2, he2⟩
      · have hj1 : j < (s.log n1).length := Nat.lt_of_le_of_lt hj (getElem?_some_lt h1Old)
        have hj2 : j < (s.log n2).length := Nat.lt_of_le_of_lt hj (getElem?_some_lt h2Old)
        rw [hLogPres n1 j hj1, hLogPres n2 j hj2]
        exact hInv.logMatch n1 n2 i e1 e2 h1Old h2Old hterm j hj
      · have hterm1 : e1.term = t := by rw [hterm, he2]
        have hInL := hInv.leaderContains t n hLeader hCur n1 i e1 h1Old hterm1
        rw [hi2, List.getElem?_eq_none (Nat.le_refl _)] at hInL
        cases hInL
    · rcases hLogCase n2 i e2 h2 with h2Old | ⟨hn2, _, _⟩
      · have hterm2 : e2.term = t := by rw [← hterm, he1]
        have hInL := hInv.leaderContains t n hLeader hCur n2 i e2 h2Old hterm2
        rw [hi1, List.getElem?_eq_none (Nat.le_refl _)] at hInL
        cases hInL
      · rw [hn1, hn2]
  · intro t' L hL hCurL m i e hm het
    dsimp only at hL hCurL hm ⊢
    rcases hLogCase m i e hm with hOld | ⟨hmEq, hiEq, heEq⟩
    · have hInL := hInv.leaderContains t' L hL hCurL m i e hOld het
      rw [hLogPres L i (getElem?_some_lt hInL)]
      exact hInL
    · have ht' : t' = t := by rw [← het, heEq]
      subst ht'
      rw [hLeader] at hL
      cases hL
      rw [hiEq, heEq]
      simp only [↓reduceIte]
      rw [List.getElem?_append_right (Nat.le_refl _)]
      simp [newE]
  · intro m i e hm
    dsimp only at hm ⊢
    rcases hLogCase m i e hm with hOld | ⟨_, _, heEq⟩
    · exact hInv.entryHasLeader m i e hOld
    · rw [heEq]
      dsimp only [newE]
      rw [hLeader]
      simp

private theorem inv_replicate {s : State} (hInv : Invariant s)
    {src dst prevLen : Nat} {e0 : Entry}
    (hNotLeader : s.leader (s.currentTerm dst) ≠ some dst)
    (hSrc : (s.log src)[prevLen]? = some e0)
    (hPrev : prevLen = 0 ∨ (s.log dst)[prevLen - 1]? = (s.log src)[prevLen - 1]?) :
    Invariant
      { log := fun n' => if n' = dst then (s.log dst).take prevLen ++ [e0] else s.log n'
        leader := s.leader
        currentTerm := fun n' => if n' = dst then max (s.currentTerm dst) e0.term else s.currentTerm n' } := by
  have hPrevLenLe : prevLen ≤ (s.log dst).length := by
    by_cases hp : prevLen = 0
    · omega
    · rcases hPrev with h0 | hEq
      · exact False.elim (hp h0)
      · have hSrcLt : prevLen < (s.log src).length := getElem?_some_lt hSrc
        have hPrevLtSrc : prevLen - 1 < (s.log src).length := by omega
        have hSrcPrevSome : ∃ ep, (s.log src)[prevLen - 1]? = some ep :=
          ⟨(s.log src)[prevLen - 1]'hPrevLtSrc, List.getElem?_eq_getElem hPrevLtSrc⟩
        rcases hSrcPrevSome with ⟨ep, hep⟩
        rw [hep] at hEq
        have hDstLt := getElem?_some_lt hEq
        omega
  have hTakeLen : ((s.log dst).take prevLen).length = prevLen := by
    rw [List.length_take]
    exact Nat.min_eq_left hPrevLenLe
  have hDstMatchSrc : ∀ k, k ≤ prevLen →
      ((s.log dst).take prevLen ++ [e0])[k]? = (s.log src)[k]? := by
    intro k hk
    by_cases hlt : k < prevLen
    · have hltTake : k < ((s.log dst).take prevLen).length := by omega
      rw [List.getElem?_append_left hltTake, List.getElem?_take_of_lt hlt]
      rcases hPrev with rfl | hEq
      · omega
      · have hSrcLt : prevLen < (s.log src).length := getElem?_some_lt hSrc
        have hPrevLtSrc : prevLen - 1 < (s.log src).length := by omega
        let ep := (s.log src)[prevLen - 1]'hPrevLtSrc
        have hSrcPrev : (s.log src)[prevLen - 1]? = some ep := List.getElem?_eq_getElem hPrevLtSrc
        have hDstPrev : (s.log dst)[prevLen - 1]? = some ep := by rw [hEq, hSrcPrev]
        exact hInv.logMatch dst src (prevLen - 1) ep ep hDstPrev hSrcPrev rfl k (by omega)
    · have heq : k = prevLen := by omega
      subst heq
      rw [List.getElem?_append_right (by omega), hTakeLen]
      simp [hSrc]
  have hDstLen : ((s.log dst).take prevLen ++ [e0]).length = prevLen + 1 := by
    simp [hTakeLen]
  refine
    { logMatch := ?_
      leaderContains := ?_
      entryHasLeader := ?_
      leaderTermLe := ?_ }
  · intro n1 n2 i e1 e2 h1 h2 hterm j hj
    dsimp only at h1 h2 ⊢
    let orig : Nat → Nat := fun m => if m = dst then src else m
    have hMap : ∀ m e,
        ((if m = dst then (s.log dst).take prevLen ++ [e0] else s.log m)[i]? = some e) →
        (s.log (orig m))[i]? = some e ∧
        (if m = dst then (s.log dst).take prevLen ++ [e0] else s.log m)[j]? = (s.log (orig m))[j]? := by
      intro m e hm
      by_cases hmd : m = dst
      · subst hmd
        simp only [↓reduceIte] at hm ⊢
        have hiLt : i < prevLen + 1 := by
          have := getElem?_some_lt hm
          rwa [hDstLen] at this
        have hiLe : i ≤ prevLen := by omega
        have hjLe : j ≤ prevLen := by omega
        dsimp only [orig]
        simp only [↓reduceIte]
        refine ⟨?_, hDstMatchSrc j hjLe⟩
        rwa [hDstMatchSrc i hiLe] at hm
      · simp only [hmd, ↓reduceIte] at hm ⊢
        dsimp only [orig]
        simp only [hmd, ↓reduceIte]
        exact ⟨hm, trivial⟩
    rcases hMap n1 e1 h1 with ⟨h1', hj1⟩
    rcases hMap n2 e2 h2 with ⟨h2', hj2⟩
    rw [hj1, hj2]
    exact hInv.logMatch (orig n1) (orig n2) i e1 e2 h1' h2' hterm j hj
  · intro t' L hL hCurL m i e hm het
    dsimp only at hL hCurL hm ⊢
    have hLne : L ≠ dst := by
      intro hEq
      subst hEq
      simp only [↓reduceIte] at hCurL
      have hle := hInv.leaderTermLe t' L hL
      have hCurEq : s.currentTerm L = t' := by omega
      rw [hCurEq] at hNotLeader
      exact hNotLeader hL
    simp only [hLne, ↓reduceIte] at hCurL ⊢
    by_cases hmd : m = dst
    · subst hmd
      simp only [↓reduceIte] at hm
      have hiLe : i ≤ prevLen := by
        have := getElem?_some_lt hm
        rw [hDstLen] at this
        omega
      rw [hDstMatchSrc i hiLe] at hm
      exact hInv.leaderContains t' L hL hCurL src i e hm het
    · simp only [hmd, ↓reduceIte] at hm
      exact hInv.leaderContains t' L hL hCurL m i e hm het
  · intro m i e hm
    dsimp only at hm ⊢
    by_cases hmd : m = dst
    · subst hmd
      simp only [↓reduceIte] at hm
      have hiLe : i ≤ prevLen := by
        have := getElem?_some_lt hm
        rw [hDstLen] at this
        omega
      rw [hDstMatchSrc i hiLe] at hm
      exact hInv.entryHasLeader src i e hm
    · simp only [hmd, ↓reduceIte] at hm
      exact hInv.entryHasLeader m i e hm
  · intro t' L hL
    dsimp only at hL ⊢
    have hle := hInv.leaderTermLe t' L hL
    by_cases hLd : L = dst
    · subst hLd
      simp only [↓reduceIte]
      omega
    · simp only [hLd, ↓reduceIte]
      exact hle

private theorem reachable_inv {s : State} (h : Reachable s) : Invariant s := by
  induction h with
  | init => exact inv_init
  | step _ hStep ih =>
    cases hStep with
    | elect _ _ hNoLeader hTerm => exact inv_elect ih hNoLeader hTerm
    | leaderAppend _ _ _ hLeader hCur => exact inv_leaderAppend ih hLeader hCur
    | replicate _ _ _ _ hNotLeader hSrc hPrev => exact inv_replicate ih hNotLeader hSrc hPrev

end RaftLogMatchingProof

theorem solution : Autoprize.Statement := by
  intro s hReach
  exact (RaftLogMatchingProof.reachable_inv hReach).logMatch
