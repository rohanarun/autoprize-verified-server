-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #148)

import Spec
open Autoprize

namespace AutoprizeSolution

theorem foldl_cpu (ps : List Pod) (n : Nat) :
    ps.foldl (fun a p => a + p.cpu) n = n + sumCpu ps := by
  induction ps generalizing n with
  | nil => simp [sumCpu]
  | cons q qs ih =>
    show List.foldl (fun a p => a + p.cpu) (n + q.cpu) qs
        = n + List.foldl (fun a p => a + p.cpu) (0 + q.cpu) qs
    rw [ih (n + q.cpu), ih (0 + q.cpu)]
    omega

theorem foldl_mem (ps : List Pod) (n : Nat) :
    ps.foldl (fun a p => a + p.mem) n = n + sumMem ps := by
  induction ps generalizing n with
  | nil => simp [sumMem]
  | cons q qs ih =>
    show List.foldl (fun a p => a + p.mem) (n + q.mem) qs
        = n + List.foldl (fun a p => a + p.mem) (0 + q.mem) qs
    rw [ih (n + q.mem), ih (0 + q.mem)]
    omega

theorem sumCpu_nil : sumCpu [] = 0 := rfl

theorem sumMem_nil : sumMem [] = 0 := rfl

theorem sumCpu_cons (q : Pod) (qs : List Pod) :
    sumCpu (q :: qs) = q.cpu + sumCpu qs := by
  show List.foldl (fun a p => a + p.cpu) (0 + q.cpu) qs = q.cpu + sumCpu qs
  rw [foldl_cpu]
  omega

theorem sumMem_cons (q : Pod) (qs : List Pod) :
    sumMem (q :: qs) = q.mem + sumMem qs := by
  show List.foldl (fun a p => a + p.mem) (0 + q.mem) qs = q.mem + sumMem qs
  rw [foldl_mem]
  omega

theorem sumCpu_append (l1 l2 : List Pod) :
    sumCpu (l1 ++ l2) = sumCpu l1 + sumCpu l2 := by
  induction l1 with
  | nil =>
    rw [List.nil_append, sumCpu_nil]
    omega
  | cons q qs ih =>
    rw [List.cons_append, sumCpu_cons, sumCpu_cons, ih]
    omega

theorem sumMem_append (l1 l2 : List Pod) :
    sumMem (l1 ++ l2) = sumMem l1 + sumMem l2 := by
  induction l1 with
  | nil =>
    rw [List.nil_append, sumMem_nil]
    omega
  | cons q qs ih =>
    rw [List.cons_append, sumMem_cons, sumMem_cons, ih]
    omega

theorem step_preserves (maxCpu maxMem : Nat) (a b : List Pod)
    (hs : Step maxCpu maxMem a b)
    (h : sumCpu a ≤ maxCpu ∧ sumMem a ≤ maxMem) :
    sumCpu b ≤ maxCpu ∧ sumMem b ≤ maxMem := by
  cases hs with
  | schedule p hC hM =>
    have e1 := sumCpu_cons p a
    have e2 := sumMem_cons p a
    constructor <;> omega
  | terminate p pre post hSplit =>
    subst hSplit
    obtain ⟨h1, h2⟩ := h
    have e1 := sumCpu_append pre (p :: post)
    have e2 := sumCpu_append pre post
    have e3 := sumCpu_cons p post
    have e4 := sumMem_append pre (p :: post)
    have e5 := sumMem_append pre post
    have e6 := sumMem_cons p post
    constructor <;> omega

theorem reachable_bound (maxCpu maxMem : Nat) (ps : List Pod)
    (h : Reachable maxCpu maxMem ps) :
    sumCpu ps ≤ maxCpu ∧ sumMem ps ≤ maxMem := by
  induction h with
  | init =>
    rw [sumCpu_nil, sumMem_nil]
    exact ⟨Nat.zero_le _, Nat.zero_le _⟩
  | step _ hs ih =>
    exact step_preserves maxCpu maxMem _ _ hs ih

end AutoprizeSolution

theorem solution : Statement := by
  intro maxCpu maxMem ps h
  exact AutoprizeSolution.reachable_bound maxCpu maxMem ps h
