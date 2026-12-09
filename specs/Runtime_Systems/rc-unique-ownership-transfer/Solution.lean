-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #926)

import Spec
open Autoprize

theorem ite_one (b : Bool) (h : b = true) : (if b = true then 1 else 0) = 1 := by
  simp [h]

theorem ite_zero (b : Bool) (h : ¬ b = true) : (if b = true then 1 else 0) = 0 := by
  simp [h]

theorem count_succ (n : Nat) (f : Nat → Bool) :
    ownerCount (n+1) f = ownerCount n f + (if f n = true then 1 else 0) := by
  by_cases h : f n = true <;> simp [ownerCount, List.range_succ, List.countP_append, h]

theorem count_pos (n : Nat) (f : Nat → Bool) (j : Nat) (hj : j < n) (hf : f j = true) :
    1 ≤ ownerCount n f := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [count_succ]
    by_cases h : j < n
    · have := ih h
      omega
    · have hjn : j = n := by omega
      rw [hjn] at hf
      rw [ite_one (f n) hf]
      omega

theorem count_zero (n : Nat) (f : Nat → Bool) (h : ∀ j, j < n → f j = false) :
    ownerCount n f = 0 := by
  induction n with
  | zero => simp [ownerCount]
  | succ n ih =>
    rw [count_succ, ih (fun j hj => h j (by omega))]
    have hn := h n (by omega)
    simp [hn]

theorem count_unique (n : Nat) (f : Nat → Bool) (hc : ownerCount n f ≤ 1)
    (i j : Nat) (hi : i < n) (hj : j < n) (hfi : f i = true) (hfj : f j = true) : i = j := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [count_succ] at hc
    have hc' : ownerCount n f ≤ 1 := by
      by_cases hn : f n = true
      · rw [ite_one (f n) hn] at hc
        omega
      · rw [ite_zero (f n) hn] at hc
        omega
    by_cases hi' : i < n
    · by_cases hj' : j < n
      · exact ih hc' hi' hj'
      · have hjn : j = n := by omega
        rw [hjn] at hfj
        rw [ite_one (f n) hfj] at hc
        have := count_pos n f i hi' hfi
        omega
    · have hin : i = n := by omega
      by_cases hj' : j < n
      · rw [hin] at hfi
        rw [ite_one (f n) hfi] at hc
        have := count_pos n f j hj' hfj
        omega
      · omega

theorem count_of_unique (n : Nat) (f : Nat → Bool)
    (h : ∀ i j, i < n → j < n → f i = true → f j = true → i = j) : ownerCount n f ≤ 1 := by
  induction n with
  | zero => simp [ownerCount]
  | succ n ih =>
    rw [count_succ]
    have ih' := ih (fun i j hi hj => h i j (by omega) (by omega))
    by_cases hn : f n = true
    · have hz : ownerCount n f = 0 := by
        apply count_zero
        intro j hj
        cases hfj : f j with
        | false => rfl
        | true =>
          have := h j n (by omega) (by omega) hfj hn
          omega
      rw [ite_one (f n) hn, hz]
      omega
    · rw [ite_zero (f n) hn]
      omega

theorem move_val (owns : Nat → Bool) (src dst i : Nat)
    (h : (if i == dst then true else if i == src then false else owns i) = true)
    (hne : i ≠ dst) : i ≠ src ∧ owns i = true := by
  by_cases hs : i = src
  · subst hs
    simp [hne] at h
  · simp [hne, hs] at h
    exact ⟨hs, h⟩

theorem drop_val (owns : Nat → Bool) (src i : Nat)
    (h : (if i == src then false else owns i) = true) : owns i = true := by
  by_cases hs : i = src
  · subst hs
    simp at h
  · simpa [hs] using h

theorem move_pres (n : Nat) (owns : Nat → Bool) (src dst : Nat)
    (hSrc : src < n) (hOwns : owns src = true) (hc : ownerCount n owns ≤ 1) :
    ownerCount n (fun i => if i == dst then true else if i == src then false else owns i) ≤ 1 := by
  apply count_of_unique
  intro i j hi hj hfi hfj
  have u := count_unique n owns hc
  by_cases hid : i = dst
  · by_cases hjd : j = dst
    · omega
    · have hj2 := move_val owns src dst j hfj hjd
      have := u j src hj hSrc hj2.2 hOwns
      exact absurd this hj2.1
  · have hi2 := move_val owns src dst i hfi hid
    by_cases hjd : j = dst
    · have := u i src hi hSrc hi2.2 hOwns
      exact absurd this hi2.1
    · have hj2 := move_val owns src dst j hfj hjd
      exact u i j hi hj hi2.2 hj2.2

theorem drop_pres (n : Nat) (owns : Nat → Bool) (src : Nat) (hc : ownerCount n owns ≤ 1) :
    ownerCount n (fun i => if i == src then false else owns i) ≤ 1 := by
  apply count_of_unique
  intro i j hi hj hfi hfj
  exact count_unique n owns hc i j hi hj (drop_val owns src i hfi) (drop_val owns src j hfj)

theorem step_pres (n : Nat) : ∀ (o1 o2 : Nat → Bool), OwnStep n o1 o2 →
    ownerCount n o1 ≤ 1 → ownerCount n o2 ≤ 1
  | _, _, .movePtr owns src dst hSrc _ hOwns, hc => move_pres n owns src dst hSrc hOwns hc
  | _, _, .dropPtr owns src _, hc => drop_pres n owns src hc

theorem reach_pres (n : Nat) (o1 o2 : Nat → Bool) (hr : OwnReach n o1 o2) :
    ownerCount n o1 ≤ 1 → ownerCount n o2 ≤ 1 := by
  induction hr with
  | refl => intro h; exact h
  | step _ hs ih => intro h; exact step_pres n _ _ hs (ih h)

theorem solution : Statement := by
  intro n owns0 owns h0 hr
  exact reach_pres n owns0 owns hr h0
