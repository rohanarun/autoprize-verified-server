-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #382)

import Spec
open Autoprize

theorem len_bound (labels : List Nat) (h : ∀ l ∈ labels, 0 < l) :
    2 * labels.length ≤ (labels.map (fun l => l + 1)).sum := by
  induction labels with
  | nil => simp
  | cons a t ih =>
    have ha : 0 < a := h a (by simp)
    have ht := ih (fun l hl => h l (by simp [hl]))
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

theorem valid_unpack (labels : List Nat) (h : validDnsName labels = true) :
    (∀ l ∈ labels, 0 < l ∧ l ≤ 63) ∧ dnsWireLen labels ≤ 255 := by
  unfold validDnsName at h
  simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  exact h

theorem solution : Statement := by
  intro labels h
  obtain ⟨h1, h2⟩ := valid_unpack labels h
  refine ⟨h2, h1, ?_⟩
  have hb := len_bound labels (fun l hl => (h1 l hl).1)
  unfold dnsWireLen at h2
  omega
