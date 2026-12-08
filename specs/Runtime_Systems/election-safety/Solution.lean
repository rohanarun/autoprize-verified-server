-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #23)

import Spec

namespace Autoprize

private def allVoters {n : Nat} (votes : List (Vote n)) (t : Nat) : List (Fin n) :=
  (votes.filter (fun v => v.term == t)).map (·.voter)

private theorem votersFor_add_le_allVoters {n : Nat} (votes : List (Vote n)) (t : Nat)
    {c₁ c₂ : Fin n} (hne : c₁ ≠ c₂) :
    (votersFor votes t c₁).length + (votersFor votes t c₂).length ≤ (allVoters votes t).length := by
  induction votes with
  | nil => simp [votersFor, allVoters]
  | cons v vs ih =>
    simp only [votersFor, allVoters, List.length_map] at ih ⊢
    simp only [List.filter_cons]
    by_cases ht : v.term = t
    · have htb : (v.term == t) = true := beq_iff_eq.mpr ht
      by_cases hc1 : v.candidate = c₁
      · have hc1b : (v.candidate == c₁) = true := beq_iff_eq.mpr hc1
        have hc2b : (v.candidate == c₂) = false := beq_false_of_ne (hc1 ▸ hne)
        simp [htb, hc1b, hc2b]
        omega
      · have hc1b : (v.candidate == c₁) = false := beq_false_of_ne hc1
        by_cases hc2 : v.candidate = c₂
        · have hc2b : (v.candidate == c₂) = true := beq_iff_eq.mpr hc2
          simp [htb, hc1b, hc2b]
          omega
        · have hc2b : (v.candidate == c₂) = false := beq_false_of_ne hc2
          simp [htb, hc1b, hc2b]
          omega
    · have htb : (v.term == t) = false := beq_false_of_ne ht
      simp [htb]
      exact ih

private theorem allVoters_val_pairwise {n : Nat} {votes : List (Vote n)}
    (h : Reachable n votes) (t : Nat) :
    ((allVoters votes t).map (·.val)).Pairwise (· ≠ ·) := by
  induction h with
  | init => simp [allVoters]
  | vote votes v _ hfresh ih =>
    simp only [allVoters, List.filter_cons]
    by_cases ht : v.term = t
    · have htb : (v.term == t) = true := beq_iff_eq.mpr ht
      simp only [htb, ↓reduceIte, List.map_cons, List.pairwise_cons]
      refine ⟨?_, ih⟩
      intro y hy
      simp only [List.mem_map, List.mem_filter, beq_iff_eq] at hy
      rcases hy with ⟨u, ⟨w, ⟨hwmem, hwt⟩, rfl⟩, rfl⟩
      intro heq
      have hveq : w.voter = v.voter := Fin.ext heq.symm
      exact hfresh w hwmem (hwt.trans ht.symm) hveq
    · have htb : (v.term == t) = false := beq_false_of_ne ht
      simp only [htb, Bool.false_eq_true, ↓reduceIte]
      exact ih

private theorem filter_ne_eq_self {a : Nat} :
    ∀ {l : List Nat}, (∀ y ∈ l, a ≠ y) → l.filter (· != a) = l
  | [], _ => rfl
  | x :: xs, h => by
    have hax : a ≠ x := h x (List.mem_cons_self ..)
    have hxb : (x != a) = true := bne_iff_ne.mpr hax.symm
    simp only [List.filter_cons, hxb, ↓reduceIte]
    congr 1
    exact filter_ne_eq_self (fun y hy => h y (List.mem_cons_of_mem _ hy))

private theorem length_le_filter_ne_add_one (a : Nat) :
    ∀ (l : List Nat), l.Pairwise (· ≠ ·) → l.length ≤ (l.filter (· != a)).length + 1
  | [], _ => by simp
  | x :: xs, h => by
    rw [List.pairwise_cons] at h
    rcases h with ⟨hx, hxs⟩
    by_cases hxa : x = a
    · subst hxa
      have hxb : (x != x) = false := bne_self_eq_false x
      simp only [List.filter_cons, hxb, Bool.false_eq_true, ↓reduceIte, List.length_cons]
      rw [filter_ne_eq_self hx]
      exact Nat.le_refl _
    · have hxb : (x != a) = true := bne_iff_ne.mpr hxa
      simp only [List.filter_cons, hxb, ↓reduceIte, List.length_cons]
      have ih := length_le_filter_ne_add_one a xs hxs
      omega

private theorem pairwise_filter {α : Type} {R : α → α → Prop} (p : α → Bool) :
    ∀ {l : List α}, l.Pairwise R → (l.filter p).Pairwise R
  | [], _ => List.Pairwise.nil
  | x :: xs, h => by
    rw [List.pairwise_cons] at h
    rcases h with ⟨hx, hxs⟩
    simp only [List.filter_cons]
    split
    · rw [List.pairwise_cons]
      refine ⟨fun y hy => hx y (List.mem_filter.mp hy).1, pairwise_filter p hxs⟩
    · exact pairwise_filter p hxs

private theorem nodup_length_le :
    ∀ (n : Nat) (l : List Nat), l.Pairwise (· ≠ ·) → (∀ x ∈ l, x < n) → l.length ≤ n
  | 0, [], _, _ => by simp
  | 0, x :: _, _, hlt => absurd (hlt x (List.mem_cons_self ..)) (Nat.not_lt_zero x)
  | n + 1, l, hp, hlt => by
    have h1 := length_le_filter_ne_add_one n l hp
    have h2 : (l.filter (· != n)).length ≤ n := by
      apply nodup_length_le n (l.filter (· != n)) (pairwise_filter _ hp)
      intro x hx
      rw [List.mem_filter] at hx
      have hxn : x ≠ n := bne_iff_ne.mp hx.2
      have hlt' : x < n + 1 := hlt x hx.1
      omega
    omega

end Autoprize

theorem solution : Autoprize.Statement := by
  intro n votes hreach t c₁ c₂ h1 h2
  by_cases heq : c₁ = c₂
  · exact heq
  · exfalso
    have hsum := Autoprize.votersFor_add_le_allVoters votes t heq
    have hpw := Autoprize.allVoters_val_pairwise hreach t
    have hlt : ∀ x ∈ (Autoprize.allVoters votes t).map (·.val), x < n := by
      intro x hx
      rw [List.mem_map] at hx
      rcases hx with ⟨u, _, rfl⟩
      exact u.isLt
    have hlen := Autoprize.nodup_length_le n ((Autoprize.allVoters votes t).map (·.val)) hpw hlt
    rw [List.length_map] at hlen
    unfold Autoprize.IsLeader at h1 h2
    omega
