-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #27)

import Spec

namespace Autoprize

private abbrev winPred (a w : Nat) : Nat × Bool → Bool :=
  fun p => p.2 && decide (a ≤ p.1) && decide (p.1 ≤ a + w)

private theorem request_last (cap rate : Nat) (b : Bucket) (t : Nat) :
    (b.request cap rate t).2.last = t := by
  unfold Bucket.request
  dsimp only
  split <;> rfl

private theorem request_step (cap rate : Nat) (b : Bucket) (t : Nat) :
    (if (b.request cap rate t).1 then 1 else 0) + (b.request cap rate t).2.tokens =
      min cap (b.tokens + (t - b.last) * rate) := by
  unfold Bucket.request
  dsimp only
  split <;> simp <;> omega

private theorem filter_cons_le (a w t : Nat) (admitted : Bool) (rest : List (Nat × Bool)) :
    (((t, admitted) :: rest).filter (winPred a w)).length ≤
      (if admitted then 1 else 0) + (rest.filter (winPred a w)).length := by
  rw [List.filter_cons]
  cases admitted
  · simp [winPred]
  · cases winPred a w (t, true) <;> simp <;> omega

private theorem decisions_filter_eq_zero_of_gt (cap rate a w : Nat) :
    ∀ (b : Bucket) (ts : List Nat), (∀ t ∈ ts, a + w < t) →
      ((decisions cap rate b ts).filter (winPred a w)).length = 0
  | _, [], _ => rfl
  | b, t :: ts, hgt => by
    have ht : a + w < t := hgt t (by simp)
    have hts : ∀ x ∈ ts, a + w < x := fun x hx => hgt x (by simp [hx])
    have hpred : winPred a w (t, (b.request cap rate t).1) = false := by
      simp [winPred]
      omega
    simp only [decisions, List.filter_cons, hpred]
    exact decisions_filter_eq_zero_of_gt cap rate a w (b.request cap rate t).2 ts hts

private theorem decisions_bound_potential (cap rate a w : Nat) :
    ∀ (b : Bucket) (ts : List Nat),
      ts.Pairwise (· ≤ ·) → (∀ t ∈ ts, b.last ≤ t) →
      ((decisions cap rate b ts).filter (winPred a w)).length ≤
        b.tokens + (a + w - b.last) * rate
  | _, [], _, _ => by simp [decisions]
  | b, t :: ts, hp, hle => by
    have hpt := List.pairwise_cons.mp hp
    have hbt : b.last ≤ t := hle t (by simp)
    by_cases htw : t ≤ a + w
    · have hlast := request_last cap rate b t
      have hih := decisions_bound_potential cap rate a w (b.request cap rate t).2 ts hpt.2
        (fun x hx => by rw [hlast]; exact hpt.1 x hx)
      rw [hlast] at hih
      have hstep := request_step cap rate b t
      have hmin : min cap (b.tokens + (t - b.last) * rate) ≤ b.tokens + (t - b.last) * rate :=
        Nat.min_le_right _ _
      have hsub : (t - b.last) * rate + (a + w - t) * rate = (a + w - b.last) * rate := by
        rw [← Nat.add_mul]
        have : (t - b.last) + (a + w - t) = a + w - b.last := by omega
        rw [this]
      have hcons := filter_cons_le a w t (b.request cap rate t).1
        (decisions cap rate (b.request cap rate t).2 ts)
      unfold decisions
      dsimp only
      omega
    · have hgt : ∀ x ∈ t :: ts, a + w < x := by
        intro x hx
        rcases List.mem_cons.mp hx with rfl | hx'
        · omega
        · have := hpt.1 x hx'
          omega
      have hzero := decisions_filter_eq_zero_of_gt cap rate a w b (t :: ts) hgt
      omega

private theorem decisions_bound_cap (cap rate a w : Nat) :
    ∀ (b : Bucket) (ts : List Nat),
      ts.Pairwise (· ≤ ·) → (∀ t ∈ ts, b.last ≤ t) →
      ((decisions cap rate b ts).filter (winPred a w)).length ≤ cap + w * rate
  | _, [], _, _ => by simp [decisions]
  | b, t :: ts, hp, hle => by
    have hpt := List.pairwise_cons.mp hp
    have hlast := request_last cap rate b t
    by_cases hat : a ≤ t
    · by_cases htw : t ≤ a + w
      · have hpot := decisions_bound_potential cap rate a w (b.request cap rate t).2 ts hpt.2
          (fun x hx => by rw [hlast]; exact hpt.1 x hx)
        rw [hlast] at hpot
        have hstep := request_step cap rate b t
        have hmin : min cap (b.tokens + (t - b.last) * rate) ≤ cap := Nat.min_le_left _ _
        have hmul : (a + w - t) * rate ≤ w * rate :=
          Nat.mul_le_mul_right rate (by omega)
        have hcons := filter_cons_le a w t (b.request cap rate t).1
          (decisions cap rate (b.request cap rate t).2 ts)
        unfold decisions
        dsimp only
        omega
      · have hgt : ∀ x ∈ t :: ts, a + w < x := by
          intro x hx
          rcases List.mem_cons.mp hx with rfl | hx'
          · omega
          · have := hpt.1 x hx'
            omega
        have hzero := decisions_filter_eq_zero_of_gt cap rate a w b (t :: ts) hgt
        omega
    · have hpred : winPred a w (t, (b.request cap rate t).1) = false := by
        simp [winPred]
        omega
      simp only [decisions, List.filter_cons, hpred]
      exact decisions_bound_cap cap rate a w (b.request cap rate t).2 ts hpt.2
        (fun x hx => by rw [hlast]; exact hpt.1 x hx)

end Autoprize

theorem solution : Autoprize.Statement := by
  intro cap rate times hp a w
  have h := Autoprize.decisions_bound_cap cap rate a w ⟨cap, 0⟩ times hp (fun t _ => Nat.zero_le t)
  simpa [Nat.mul_comm] using h
