-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #31)

import Spec

namespace Autoprize

private theorem q_pos : 0 < q := by decide

private theorem powMod_lt (a e : Nat) : powMod a e < q := by
  cases e with
  | zero => simp [powMod]; decide
  | succ e => exact Nat.mod_lt _ q_pos

private theorem powMod_mod (a e : Nat) : powMod a e % q = powMod a e :=
  Nat.mod_eq_of_lt (powMod_lt a e)

private theorem powMod_add (a e1 e2 : Nat) :
    powMod a (e1 + e2) = (powMod a e1 * powMod a e2) % q := by
  induction e1 with
  | zero =>
    simp only [Nat.zero_add, powMod, Nat.one_mul, powMod_mod]
  | succ e1 ih =>
    rw [Nat.succ_add]
    simp only [powMod]
    rw [ih]
    rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod]
    rw [Nat.mul_mod (a * powMod a e1 % q), Nat.mod_mod, ← Nat.mul_mod]
    rw [Nat.mul_assoc]

private theorem powMod_mul (a e1 e2 : Nat) :
    powMod a (e1 * e2) = powMod (powMod a e1) e2 := by
  induction e2 with
  | zero =>
    simp [powMod]
  | succ e2 ih =>
    rw [Nat.mul_succ, powMod_add, ih]
    simp only [powMod]
    rw [Nat.mul_comm]

private theorem powMod_two (a : Nat) : powMod a 2 = (a * a) % q := by
  simp only [powMod, Nat.mul_one]
  rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod]

private theorem powMod_two_mul (a e : Nat) :
    powMod a (2 * e) = powMod ((a * a) % q) e := by
  rw [powMod_mul, powMod_two]

private theorem powMod_one_base (e : Nat) : powMod 1 e = 1 := by
  induction e with
  | zero => rfl
  | succ e ih =>
    simp only [powMod, ih, Nat.mul_one]
    decide

private theorem sumMod_congr {n : Nat} {g1 g2 : Nat -> Nat}
    (h : ∀ j, j < n -> g1 j = g2 j) : sumMod n g1 = sumMod n g2 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumMod]
    rw [ih (fun j hj => h j (Nat.lt_succ_of_lt hj)), h n (Nat.lt_succ_self n)]

private theorem add_mod_four (a b c d : Nat) :
    (((a + b) % q + c) % q + d) % q = ((a + c) % q + (b + d) % q) % q := by
  simp only [Nat.mod_add_mod, Nat.add_mod_mod]
  congr 1
  omega

private theorem sumMod_split (n : Nat) (g : Nat -> Nat) :
    sumMod (2 * n) g =
      (sumMod n (fun j => g (2 * j)) + sumMod n (fun j => g (2 * j + 1))) % q := by
  induction n with
  | zero => simp [sumMod]
  | succ n ih =>
    have h2 : 2 * (n + 1) = (2 * n + 1) + 1 := by omega
    rw [h2]
    simp only [sumMod]
    rw [ih]
    exact add_mod_four _ _ _ _

private theorem sumMod_mul_left (n c : Nat) (g : Nat -> Nat) :
    sumMod n (fun j => (c * g j) % q) = (c * sumMod n g) % q := by
  induction n with
  | zero => simp [sumMod]
  | succ n ih =>
    simp only [sumMod, ih]
    rw [← Nat.add_mod, ← Nat.mul_add]
    rw [Nat.mul_mod c (sumMod n g + g n), Nat.mul_mod c ((sumMod n g + g n) % q), Nat.mod_mod]

private theorem neg_mod_eq {t : Nat} (ht : t < q) :
    ((q - 1) * t) % q = (q - t) % q := by
  cases t with
  | zero => simp [q]
  | succ t' =>
    have h : (q - 1) * (t' + 1) = q * t' + (q - (t' + 1)) := by
      unfold q at *
      omega
    rw [h, Nat.mul_add_mod]

private theorem add_neg_mod (e : Nat) {t : Nat} (ht : t < q) :
    (e + ((q - 1) * t) % q) % q = (e + q - t) % q := by
  rw [neg_mod_eq ht, Nat.add_mod, Nat.mod_mod, ← Nat.add_mod]
  have h : e + (q - t) = e + q - t := by omega
  rw [h]

private theorem mul_mod_reassoc (a b c : Nat) :
    (a * ((b * c) % q)) % q = (b * ((a * c) % q)) % q := by
  rw [Nat.mul_mod a ((b * c) % q), Nat.mod_mod, ← Nat.mul_mod]
  rw [Nat.mul_mod b ((a * c) % q), Nat.mod_mod, ← Nat.mul_mod]
  rw [Nat.mul_left_comm]

private theorem naiveDFT_period (half w2 : Nat) (h1 : powMod w2 half = 1)
    (g : Nat -> Nat) (r : Nat) :
    naiveDFT half w2 g (r + half) = naiveDFT half w2 g r := by
  unfold naiveDFT
  apply sumMod_congr
  intro j _
  have hp : powMod w2 (j * (r + half)) = powMod w2 (j * r) := by
    rw [Nat.mul_add, powMod_add, Nat.mul_comm j half, powMod_mul w2 half j, h1, powMod_one_base,
      Nat.mul_one, powMod_mod]
  rw [hp]

private theorem ctNTT_eq_naiveDFT :
    ∀ (m w : Nat), (m > 0 -> powMod w (2 ^ (m - 1)) = q - 1) ->
    ∀ (f : Nat -> Nat) (k : Nat), k < 2 ^ m ->
      ctNTT m w f k = naiveDFT (2 ^ m) w f k := by
  intro m
  induction m with
  | zero =>
    intro w _ f k _
    simp only [ctNTT, naiveDFT, Nat.pow_zero, sumMod, Nat.zero_mul, powMod, Nat.zero_add,
      Nat.mul_one, Nat.mod_mod]
  | succ m ih =>
    intro w hw f k hk
    have hwm : powMod w (2 ^ m) = q - 1 := hw (Nat.succ_pos m)
    let half := 2 ^ m
    let w2 := (w * w) % q
    let ev := fun j => f (2 * j)
    let od := fun j => f (2 * j + 1)
    have hw2_ih : m > 0 -> powMod w2 (2 ^ (m - 1)) = q - 1 := by
      intro hm
      change powMod ((w * w) % q) (2 ^ (m - 1)) = q - 1
      rw [← powMod_two_mul]
      have hexp : 2 * 2 ^ (m - 1) = 2 ^ m := by
        cases m with
        | zero => omega
        | succ m' =>
          simp only [Nat.succ_sub_one, Nat.pow_succ, Nat.mul_comm]
      rw [hexp, hwm]
    have hw2_one : powMod w2 half = 1 := by
      change powMod ((w * w) % q) (2 ^ m) = 1
      rw [← powMod_two_mul, Nat.two_mul, powMod_add, hwm]
      decide
    have hpow_succ : 2 ^ (m + 1) = 2 * half := by
      change 2 ^ (m + 1) = 2 * 2 ^ m
      rw [Nat.pow_succ, Nat.mul_comm]
    have hsplit : naiveDFT (2 ^ (m + 1)) w f k =
        (naiveDFT half w2 ev k + (powMod w k * naiveDFT half w2 od k) % q) % q := by
      unfold naiveDFT
      rw [hpow_succ, sumMod_split]
      have hev : sumMod half (fun j => (f (2 * j) * powMod w (2 * j * k)) % q) =
          sumMod half (fun j => (ev j * powMod w2 (j * k)) % q) := by
        apply sumMod_congr
        intro j _
        rw [Nat.mul_assoc 2 j k, powMod_two_mul]
      have hod : sumMod half (fun j => (f (2 * j + 1) * powMod w ((2 * j + 1) * k)) % q) =
          (powMod w k * sumMod half (fun j => (od j * powMod w2 (j * k)) % q)) % q := by
        rw [← sumMod_mul_left]
        apply sumMod_congr
        intro j _
        have hexp : (2 * j + 1) * k = k + 2 * (j * k) := by
          rw [Nat.add_mul, Nat.one_mul, Nat.add_comm, Nat.mul_assoc]
        rw [hexp, powMod_add, powMod_two_mul, mul_mod_reassoc]
      rw [hev, hod]
    rw [hsplit]
    simp only [ctNTT]
    split
    · rename_i hlt
      rw [ih w2 hw2_ih ev k hlt, ih w2 hw2_ih od k hlt]
    · rename_i hge
      have hlt_r : k - half < half := by
        rw [hpow_succ] at hk
        omega
      have hk_eq : k = (k - half) + half := by omega
      have hev_eq : naiveDFT half w2 ev k = naiveDFT half w2 ev (k - half) := by
        conv => lhs; rw [hk_eq]
        exact naiveDFT_period half w2 hw2_one ev (k - half)
      have hod_eq : naiveDFT half w2 od k = naiveDFT half w2 od (k - half) := by
        conv => lhs; rw [hk_eq]
        exact naiveDFT_period half w2 hw2_one od (k - half)
      rw [hev_eq, hod_eq, ih w2 hw2_ih ev (k - half) hlt_r, ih w2 hw2_ih od (k - half) hlt_r]
      have hpow_k : powMod w k = (powMod w (k - half) * (q - 1)) % q := by
        conv => lhs; rw [hk_eq]
        rw [powMod_add, hwm]
      rw [hpow_k]
      let o := naiveDFT half w2 od (k - half)
      have hodd_term : (((powMod w (k - half) * (q - 1)) % q) * o) % q =
          ((q - 1) * ((powMod w (k - half) * o) % q)) % q := by
        rw [Nat.mul_mod ((powMod w (k - half) * (q - 1)) % q), Nat.mod_mod, ← Nat.mul_mod]
        rw [Nat.mul_mod (q - 1) ((powMod w (k - half) * o) % q), Nat.mod_mod, ← Nat.mul_mod]
        rw [Nat.mul_comm (powMod w (k - half)) (q - 1), Nat.mul_assoc]
      rw [hodd_term]
      exact (add_neg_mod _ (Nat.mod_lt _ q_pos)).symm

end Autoprize

theorem solution : Autoprize.Statement := by
  intro f k hk
  exact Autoprize.ctNTT_eq_naiveDFT 7 Autoprize.omega (fun _ => by decide) f k hk
