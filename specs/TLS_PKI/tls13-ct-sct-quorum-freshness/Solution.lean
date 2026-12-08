-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #390)

import Spec
open Autoprize

theorem nodup_ed (l : List Nat) : l.eraseDups.Nodup := by
  first
    | exact List.nodup_eraseDups l
    | exact List.nodup_eraseDups
    | (have key : ∀ (l bs : List Nat), bs.Nodup →
          (∀ x, x ∈ List.eraseDups.loop l bs → x ∈ l ∨ x ∈ bs) ∧
            (List.eraseDups.loop l bs).Nodup := by
         intro l
         induction l with
         | nil =>
           intro bs hbs
           have e : List.eraseDups.loop [] bs = bs.reverse := by
             first | rfl | simp [List.eraseDups.loop]
           rw [e]
           refine ⟨fun x hx => Or.inr (List.mem_reverse.1 hx), ?_⟩
           first | exact List.nodup_reverse.2 hbs | simpa using hbs | grind
         | cons a as ih =>
           intro bs hbs
           by_cases h : a ∈ bs
           · have e : List.eraseDups.loop (a :: as) bs = List.eraseDups.loop as bs := by
               first
                 | simp [List.eraseDups.loop, h]
                 | (unfold List.eraseDups.loop; simp [List.elem_eq_mem, h])
                 | grind [List.eraseDups.loop]
             rw [e]
             obtain ⟨h1, h2⟩ := ih bs hbs
             refine ⟨fun x hx => ?_, h2⟩
             rcases h1 x hx with h' | h'
             · exact Or.inl (List.mem_cons_of_mem a h')
             · exact Or.inr h'
           · have e : List.eraseDups.loop (a :: as) bs = List.eraseDups.loop as (a :: bs) := by
               first
                 | simp [List.eraseDups.loop, h]
                 | (unfold List.eraseDups.loop; simp [List.elem_eq_mem, h])
                 | grind [List.eraseDups.loop]
             rw [e]
             have hbs' : (a :: bs).Nodup := by
               first
                 | exact List.nodup_cons.2 ⟨h, hbs⟩
                 | exact List.Pairwise.cons (fun b hb hab => h (hab ▸ hb)) hbs
                 | simp [List.nodup_cons, h, hbs]
                 | grind
             obtain ⟨h1, h2⟩ := ih (a :: bs) hbs'
             refine ⟨fun x hx => ?_, h2⟩
             rcases h1 x hx with h' | h'
             · exact Or.inl (List.mem_cons_of_mem a h')
             · rcases List.mem_cons.1 h' with h'' | h''
               · exact Or.inl (by simp [h''])
               · exact Or.inr h''
       exact (key l [] (by first | exact List.Pairwise.nil | exact List.nodup_nil | simp)).2)
    | (have key : ∀ (n : Nat) (l : List Nat), l.length ≤ n →
          (∀ x, x ∈ l.eraseDups → x ∈ l) ∧ l.eraseDups.Nodup := by
         intro n
         induction n with
         | zero =>
           intro l hl
           cases l with
           | nil =>
             have e : ([] : List Nat).eraseDups = [] := by
               first | rfl | simp [List.eraseDups] | decide
             rw [e]
             exact ⟨fun x hx => hx, List.Pairwise.nil⟩
           | cons a as => simp at hl
         | succ n ih =>
           intro l hl
           cases l with
           | nil =>
             have e : ([] : List Nat).eraseDups = [] := by
               first | rfl | simp [List.eraseDups] | decide
             rw [e]
             exact ⟨fun x hx => hx, List.Pairwise.nil⟩
           | cons a as =>
             rw [List.eraseDups_cons]
             have hlen : (as.filter fun b => !b == a).length ≤ as.length := by
               first
                 | exact List.length_filter_le _ _
                 | exact List.length_filter_le
                 | simp [List.length_filter_le]
                 | grind
             have hl' : (as.filter fun b => !b == a).length ≤ n := by
               simp at hl
               omega
             obtain ⟨h1, h2⟩ := ih _ hl'
             refine ⟨fun x hx => ?_, ?_⟩
             · rcases List.mem_cons.1 hx with h' | h'
               · simp [h']
               · exact List.mem_cons_of_mem a (List.mem_filter.1 (h1 x h')).1
             · refine List.Pairwise.cons (fun b hb hab => ?_) h2
               have hm := (List.mem_filter.1 (h1 b hb)).2
               subst hab
               simp at hm
       exact (key l.length l (Nat.le_refl _)).2)
    | grind

theorem valid_mem (trustedLogs : List Nat) (now : Nat) (scts : List Sct) (s : Sct)
    (hs : s ∈ validScts trustedLogs now scts) :
    s.sigOk = true ∧ s.logId ∈ trustedLogs ∧ s.ts ≤ now := by
  unfold validScts at hs
  rw [List.mem_filter] at hs
  obtain ⟨_, hp⟩ := hs
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hp
  obtain ⟨⟨h1, h2⟩, h3⟩ := hp
  refine ⟨h1, ?_, h3⟩
  first
    | exact List.elem_iff.1 h2
    | exact List.contains_iff_mem.1 h2
    | simpa using h2
    | grind

theorem solution : Statement := by
  intro trustedLogs now quorum scts h
  show quorum ≤ (uniqueLogIds (validScts trustedLogs now scts)).length ∧
    (∀ s ∈ validScts trustedLogs now scts, s.sigOk = true ∧ s.logId ∈ trustedLogs ∧ s.ts ≤ now) ∧
    (uniqueLogIds (validScts trustedLogs now scts)).Nodup
  refine ⟨?_, ?_, ?_⟩
  · unfold acceptCtPolicy at h
    exact of_decide_eq_true h
  · intro s hs
    exact valid_mem trustedLogs now scts s hs
  · unfold uniqueLogIds
    exact nodup_ed _
