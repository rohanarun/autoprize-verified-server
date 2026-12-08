-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: thijsmissiaen (proof #154)

import Spec

namespace Solution

private theorem sumFin_congr {n : Nat} {f g : Fin n -> Nat} (h : ∀ i, f i = g i) :
    Autoprize.sumFin n f = Autoprize.sumFin n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [Autoprize.sumFin]
    rw [h ⟨n, Nat.lt_succ_self n⟩, ih (fun i => h ⟨i.1, Nat.lt_succ_of_lt i.2⟩)]

private theorem sumFin_add_at :
    ∀ (n : Nat) (f : Fin n -> Nat) (k : Fin n) (amt : Nat),
      Autoprize.sumFin n (fun i => if i = k then f k + amt else f i) =
        Autoprize.sumFin n f + amt
  | 0, _, k, _ => Fin.elim0 k
  | n + 1, f, k, amt => by
    simp only [Autoprize.sumFin]
    by_cases hk : (⟨n, Nat.lt_succ_self n⟩ : Fin (n + 1)) = k
    · subst hk
      have htail :
          Autoprize.sumFin n
            (fun i =>
              if (⟨i.1, Nat.lt_succ_of_lt i.2⟩ : Fin (n + 1)) = ⟨n, Nat.lt_succ_self n⟩
              then f ⟨n, Nat.lt_succ_self n⟩ + amt
              else f ⟨i.1, Nat.lt_succ_of_lt i.2⟩) =
          Autoprize.sumFin n (fun i => f ⟨i.1, Nat.lt_succ_of_lt i.2⟩) := by
        apply sumFin_congr
        intro i
        have hne : (⟨i.1, Nat.lt_succ_of_lt i.2⟩ : Fin (n + 1)) ≠ ⟨n, Nat.lt_succ_self n⟩ := by
          intro heq
          have : i.1 = n := congrArg Fin.val heq
          omega
        simp [hne]
      simp only [↓reduceIte]
      rw [htail]
      omega
    · have hk_lt : k.1 < n := by
        have hkval : k.1 ≠ n := fun h => hk (Fin.ext h.symm)
        omega
      let k' : Fin n := ⟨k.1, hk_lt⟩
      have ih := sumFin_add_at n (fun i => f ⟨i.1, Nat.lt_succ_of_lt i.2⟩) k' amt
      have htail :
          Autoprize.sumFin n
            (fun i =>
              if (⟨i.1, Nat.lt_succ_of_lt i.2⟩ : Fin (n + 1)) = k
              then f k + amt
              else f ⟨i.1, Nat.lt_succ_of_lt i.2⟩) =
          Autoprize.sumFin n
            (fun i =>
              if i = k'
              then f ⟨k'.1, Nat.lt_succ_of_lt k'.2⟩ + amt
              else f ⟨i.1, Nat.lt_succ_of_lt i.2⟩) := by
        apply sumFin_congr
        intro i
        by_cases hi : i = k'
        · have h2 : (⟨k'.1, Nat.lt_succ_of_lt k'.2⟩ : Fin (n + 1)) = k := Fin.ext rfl
          simp [hi, h2]
        · have h1 : (⟨i.1, Nat.lt_succ_of_lt i.2⟩ : Fin (n + 1)) ≠ k := by
            intro heq
            apply hi
            have hval : i.1 = k.1 := congrArg Fin.val heq
            exact Fin.ext hval
          simp [h1, hi]
      rw [htail, ih]
      simp only [hk, ↓reduceIte]
      omega

private theorem sumFin_sub_at :
    ∀ (n : Nat) (f : Fin n -> Nat) (k : Fin n) (amt : Nat),
      amt ≤ f k ->
      Autoprize.sumFin n (fun i => if i = k then f k - amt else f i) + amt =
        Autoprize.sumFin n f
  | 0, _, k, _, _ => Fin.elim0 k
  | n + 1, f, k, amt, hEnough => by
    simp only [Autoprize.sumFin]
    by_cases hk : (⟨n, Nat.lt_succ_self n⟩ : Fin (n + 1)) = k
    · subst hk
      have htail :
          Autoprize.sumFin n
            (fun i =>
              if (⟨i.1, Nat.lt_succ_of_lt i.2⟩ : Fin (n + 1)) = ⟨n, Nat.lt_succ_self n⟩
              then f ⟨n, Nat.lt_succ_self n⟩ - amt
              else f ⟨i.1, Nat.lt_succ_of_lt i.2⟩) =
          Autoprize.sumFin n (fun i => f ⟨i.1, Nat.lt_succ_of_lt i.2⟩) := by
        apply sumFin_congr
        intro i
        have hne : (⟨i.1, Nat.lt_succ_of_lt i.2⟩ : Fin (n + 1)) ≠ ⟨n, Nat.lt_succ_self n⟩ := by
          intro heq
          have : i.1 = n := congrArg Fin.val heq
          omega
        simp [hne]
      simp only [↓reduceIte]
      rw [htail]
      omega
    · have hk_lt : k.1 < n := by
        have hkval : k.1 ≠ n := fun h => hk (Fin.ext h.symm)
        omega
      let k' : Fin n := ⟨k.1, hk_lt⟩
      have hEnough' : amt ≤ f ⟨k'.1, Nat.lt_succ_of_lt k'.2⟩ := hEnough
      have ih := sumFin_sub_at n (fun i => f ⟨i.1, Nat.lt_succ_of_lt i.2⟩) k' amt hEnough'
      have htail :
          Autoprize.sumFin n
            (fun i =>
              if (⟨i.1, Nat.lt_succ_of_lt i.2⟩ : Fin (n + 1)) = k
              then f k - amt
              else f ⟨i.1, Nat.lt_succ_of_lt i.2⟩) =
          Autoprize.sumFin n
            (fun i =>
              if i = k'
              then f ⟨k'.1, Nat.lt_succ_of_lt k'.2⟩ - amt
              else f ⟨i.1, Nat.lt_succ_of_lt i.2⟩) := by
        apply sumFin_congr
        intro i
        by_cases hi : i = k'
        · have h2 : (⟨k'.1, Nat.lt_succ_of_lt k'.2⟩ : Fin (n + 1)) = k := Fin.ext rfl
          simp [hi, h2]
        · have h1 : (⟨i.1, Nat.lt_succ_of_lt i.2⟩ : Fin (n + 1)) ≠ k := by
            intro heq
            apply hi
            have hval : i.1 = k.1 := congrArg Fin.val heq
            exact Fin.ext hval
          simp [h1, hi]
      rw [htail]
      simp only [hk, ↓reduceIte]
      omega

private theorem sumFin_step {n : Nat} {a b : Fin n -> Nat} (hStep : Autoprize.Step n a b) :
    Autoprize.sumFin n b = Autoprize.sumFin n a := by
  cases hStep with
  | transfer src dst amt hNeq hEnough =>
    let a' : Fin n -> Nat := fun i => if i = src then a src - amt else a i
    have hcongr :
        Autoprize.sumFin n (fun i => if i = src then a src - amt else if i = dst then a dst + amt else a i) =
        Autoprize.sumFin n (fun i => if i = dst then a' dst + amt else a' i) := by
      apply sumFin_congr
      intro i
      dsimp only [a']
      by_cases his : i = src
      · simp [his, hNeq]
      · by_cases hid : i = dst
        · have hds : dst ≠ src := hNeq.symm
          simp [hid, hds]
        · simp [his, hid]
    rw [hcongr, sumFin_add_at n a' dst amt, sumFin_sub_at n a src amt hEnough]

end Solution

theorem solution : Autoprize.Statement := by
  intro n initBal bal hReach
  induction hReach with
  | init => rfl
  | step _ hStep ih => rw [Solution.sumFin_step hStep, ih]
