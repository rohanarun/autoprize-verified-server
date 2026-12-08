-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #30)

import Spec

open Autoprize

private theorem bool_quorum_step (b x y : Bool) :
    (if x then 1 else 0) + (if y then 1 else 0) ≤
      1 + (if b then 1 else 0) + (if !b && x && y then 1 else 0) := by
  cases b <;> cases x <;> cases y <;> decide

private theorem countFin_quorum_bound :
    ∀ (n : Nat) (b q1 q2 : Fin n → Bool),
      countFin n q1 + countFin n q2 ≤
        n + countFin n b + countFin n (fun i => !b i && q1 i && q2 i)
  | 0, _, _, _ => by
      simp [countFin]
  | n + 1, b, q1, q2 => by
      simp only [countFin]
      have ih := countFin_quorum_bound n
        (fun i => b ⟨i.1, Nat.lt_succ_of_lt i.2⟩)
        (fun i => q1 ⟨i.1, Nat.lt_succ_of_lt i.2⟩)
        (fun i => q2 ⟨i.1, Nat.lt_succ_of_lt i.2⟩)
      have hstep := bool_quorum_step
        (b ⟨n, Nat.lt_succ_self n⟩)
        (q1 ⟨n, Nat.lt_succ_self n⟩)
        (q2 ⟨n, Nat.lt_succ_self n⟩)
      omega

private theorem exists_of_countFin_pos :
    ∀ (n : Nat) (p : Fin n → Bool),
      0 < countFin n p → ∃ i : Fin n, p i = true
  | 0, _, h => by
      simp [countFin] at h
  | n + 1, p, h => by
      simp only [countFin] at h
      cases hp : p ⟨n, Nat.lt_succ_self n⟩
      · simp [hp] at h
        obtain ⟨i, hi⟩ := exists_of_countFin_pos n (fun i => p ⟨i.1, Nat.lt_succ_of_lt i.2⟩) h
        exact ⟨⟨i.1, Nat.lt_succ_of_lt i.2⟩, hi⟩
      · exact ⟨⟨n, Nat.lt_succ_self n⟩, hp⟩

theorem solution : Autoprize.Statement := by
  intro n f byzantine q1 q2 vote v1 v2 h3f hbyz hq1 hq2 hhonest hv1 hv2
  have hbound := countFin_quorum_bound n byzantine q1 q2
  have hpos : 0 < countFin n (fun i => !byzantine i && q1 i && q2 i) := by
    omega
  obtain ⟨i, hi⟩ := exists_of_countFin_pos n (fun i => !byzantine i && q1 i && q2 i) hpos
  have hbi : byzantine i = false := by
    cases h : byzantine i <;> simp_all
  have hq1i : q1 i = true := by
    cases h : q1 i <;> simp_all
  have hq2i : q2 i = true := by
    cases h : q2 i <;> simp_all
  exact hhonest i v1 v2 hbi (hv1 i hq1i) (hv2 i hq2i)
