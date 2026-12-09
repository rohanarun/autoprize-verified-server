-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1036)

import Spec

namespace Autoprize

theorem eq_false_of_not_true {b : Bool} (h : ¬ (b = true)) : b = false := by
  cases b with
  | false => rfl
  | true => exact absurd rfl h

theorem eval_append (H : Nat → Nat → Nat) (h : Nat) (l1 l2 : List Nat) :
    evalAuditChain H h (l1 ++ l2) = evalAuditChain H (evalAuditChain H h l1) l2 := by
  induction l1 generalizing h with
  | nil => simp only [List.nil_append, evalAuditChain]
  | cons a as ih =>
      simp only [List.cons_append, evalAuditChain]
      exact ih (H h a)

theorem gate_chain (H : Nat → Nat → Nat) (root : Nat) (st : Nat × List Nat) (a : AuditReq)
    (hinv : st.1 = evalAuditChain H root st.2) :
    (stepAuditGate H st a).1 = evalAuditChain H root (stepAuditGate H st a).2 := by
  unfold stepAuditGate
  by_cases ha : a.authOk = true
  · rw [if_pos ha]
    simp only [eval_append, evalAuditChain]
    rw [hinv]
  · rw [if_neg ha]
    exact hinv

theorem gate_count (H : Nat → Nat → Nat) (st : Nat × List Nat) (a : AuditReq) :
    (stepAuditGate H st a).2.length = st.2.length + ([a].filter (fun r => r.authOk)).length := by
  unfold stepAuditGate
  by_cases ha : a.authOk = true
  · rw [if_pos ha]
    simp [ha]
  · rw [if_neg ha]
    have ha' : a.authOk = false := eq_false_of_not_true ha
    simp [ha']

theorem run_inv (H : Nat → Nat → Nat) (root : Nat) (reqs : List AuditReq) :
    ∀ (st : Nat × List Nat), st.1 = evalAuditChain H root st.2 →
      (reqs.foldl (stepAuditGate H) st).1 =
          evalAuditChain H root (reqs.foldl (stepAuditGate H) st).2 ∧
        (reqs.foldl (stepAuditGate H) st).2.length =
          st.2.length + (reqs.filter (fun r => r.authOk)).length := by
  induction reqs with
  | nil =>
      intro st h
      simp only [List.foldl_nil, List.filter_nil, List.length_nil, Nat.add_zero]
      exact ⟨h, trivial⟩
  | cons a as ih =>
      intro st h
      simp only [List.foldl_cons]
      obtain ⟨g1, g2⟩ := ih (stepAuditGate H st a) (gate_chain H root st a h)
      refine ⟨g1, ?_⟩
      have hc := gate_count H st a
      have hf : ((a :: as).filter (fun r => r.authOk)).length =
          ([a].filter (fun r => r.authOk)).length +
            (as.filter (fun r => r.authOk)).length := by
        cases ha : a.authOk with
        | true => simp [ha]; omega
        | false => simp [ha]
      omega

end Autoprize

theorem solution : Autoprize.Statement := by
  intro H root reqs
  obtain ⟨h1, h2⟩ := Autoprize.run_inv H root reqs (root, []) rfl
  refine ⟨h1, ?_⟩
  show (List.foldl (Autoprize.stepAuditGate H) (root, []) reqs).2.length =
    (reqs.filter (fun r => r.authOk)).length
  have h2' := h2
  simp only [List.length_nil, Nat.zero_add] at h2'
  exact h2'
