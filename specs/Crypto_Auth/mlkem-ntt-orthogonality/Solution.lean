-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #35)

import Spec

namespace AutoprizeProof

open Autoprize

private theorem q_pos : 0 < q := by decide

private theorem omega_mul_invOmega : (omega * invOmega) % q = 1 := by decide

private theorem inv128_mul_128 : (inv128 * 128) % q = 1 := by decide

private theorem powMod_lt (a e : Nat) : powMod a e < q := by
  cases e with
  | zero =>
    show 1 < q
    decide
  | succ e => exact Nat.mod_lt _ q_pos

private theorem sumMod_lt (n : Nat) (g : Nat -> Nat) : sumMod n g < q := by
  cases n with
  | zero =>
    show 0 < q
    decide
  | succ n => exact Nat.mod_lt _ q_pos

private theorem powMod_mod (a e : Nat) : powMod a e % q = powMod a e :=
  Nat.mod_eq_of_lt (powMod_lt a e)

private theorem sumMod_mod_self (n : Nat) (g : Nat -> Nat) : sumMod n g % q = sumMod n g :=
  Nat.mod_eq_of_lt (sumMod_lt n g)

private theorem powMod_one (e : Nat) : powMod 1 e = 1 := by
  induction e with
  | zero => rfl
  | succ e ih =>
    simp [powMod, ih]
    decide

private theorem powMod_add (a x y : Nat) :
    powMod a (x + y) = (powMod a x * powMod a y) % q := by
  induction x with
  | zero =>
    simp [powMod, powMod_mod]
  | succ x ih =>
    rw [Nat.succ_add, powMod, ih, powMod]
    rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod]
    rw [Nat.mul_mod (a * powMod a x % q), Nat.mod_mod, ← Nat.mul_mod]
    rw [Nat.mul_assoc]

private theorem powMod_mul (a x y : Nat) :
    powMod a (x * y) = powMod (powMod a x) y := by
  induction y with
  | zero => simp [powMod]
  | succ y ih =>
    rw [Nat.mul_succ, Nat.add_comm, powMod_add, ih, powMod]

private theorem powMod_two (a : Nat) : powMod a 2 = (a * a) % q := by
  simp [powMod]

private theorem powMod_omega_64 : powMod omega 64 = 3328 := by
  have h2 : powMod omega 2 = 296 := by
    rw [powMod_two]; decide
  have h4 : powMod omega 4 = 1062 := by
    change powMod omega (2 * 2) = 1062
    rw [powMod_mul, h2, powMod_two]; decide
  have h8 : powMod omega 8 = 2642 := by
    change powMod omega (4 * 2) = 2642
    rw [powMod_mul, h4, powMod_two]; decide
  have h16 : powMod omega 16 = 2580 := by
    change powMod omega (8 * 2) = 2580
    rw [powMod_mul, h8, powMod_two]; decide
  have h32 : powMod omega 32 = 1729 := by
    change powMod omega (16 * 2) = 1729
    rw [powMod_mul, h16, powMod_two]; decide
  change powMod omega (32 * 2) = 3328
  rw [powMod_mul, h32, powMod_two]; decide

private theorem powMod_omega_128 : powMod omega 128 = 1 := by
  change powMod omega (64 * 2) = 1
  rw [powMod_mul, powMod_omega_64, powMod_two]
  decide

private theorem powMod_mul_inv (e : Nat) :
    (powMod omega e * powMod invOmega e) % q = 1 := by
  induction e with
  | zero => decide
  | succ e ih =>
    simp only [powMod]
    calc
      ((omega * powMod omega e) % q * ((invOmega * powMod invOmega e) % q)) % q
          = (omega * powMod omega e * (invOmega * powMod invOmega e)) % q := by
            rw [Nat.mul_mod, Nat.mod_mod, Nat.mod_mod, ← Nat.mul_mod]
      _ = ((omega * invOmega) * (powMod omega e * powMod invOmega e)) % q := by
            congr 1
            rw [Nat.mul_assoc, Nat.mul_left_comm (powMod omega e), ← Nat.mul_assoc]
      _ = ((omega * invOmega) % q * ((powMod omega e * powMod invOmega e) % q)) % q := by
            rw [Nat.mul_mod]
      _ = (1 * 1) % q := by rw [omega_mul_invOmega, ih]
      _ = 1 := by decide

private theorem powMod_omega_mul_invOmega (j i k : Nat) :
    (powMod omega (j * k) * powMod invOmega (i * k)) % q =
      powMod ((powMod omega j * powMod invOmega i) % q) k := by
  induction k with
  | zero =>
    simp only [Nat.mul_zero, powMod]
    decide
  | succ k ih =>
    rw [Nat.mul_succ, Nat.mul_succ, powMod_add, powMod_add, powMod, ← ih]
    calc
      ((powMod omega (j * k) * powMod omega j) % q *
        ((powMod invOmega (i * k) * powMod invOmega i) % q)) % q
          = (powMod omega (j * k) * powMod omega j *
              (powMod invOmega (i * k) * powMod invOmega i)) % q := by
            rw [Nat.mul_mod, Nat.mod_mod, Nat.mod_mod, ← Nat.mul_mod]
      _ = ((powMod omega j * powMod invOmega i) *
            (powMod omega (j * k) * powMod invOmega (i * k))) % q := by
            congr 1
            rw [Nat.mul_comm (powMod omega (j * k)), Nat.mul_comm (powMod invOmega (i * k))]
            rw [Nat.mul_assoc, Nat.mul_left_comm (powMod omega (j * k)), ← Nat.mul_assoc]
      _ = ((powMod omega j * powMod invOmega i) % q *
            ((powMod omega (j * k) * powMod invOmega (i * k)) % q)) % q := by
            rw [Nat.mul_mod]

private theorem powMod_invOmega_eq_omega_sub (d : Nat) (hd : d ≤ 128) :
    powMod invOmega d = powMod omega (128 - d) := by
  have h128 : d + (128 - d) = 128 := Nat.add_sub_of_le hd
  calc
    powMod invOmega d
        = (powMod invOmega d * 1) % q := by
          rw [Nat.mul_one, powMod_mod]
    _ = (powMod invOmega d * powMod omega 128) % q := by
          rw [powMod_omega_128]
    _ = (powMod invOmega d * powMod omega (d + (128 - d))) % q := by
          rw [h128]
    _ = (powMod invOmega d * ((powMod omega d * powMod omega (128 - d)) % q)) % q := by
          rw [powMod_add]
    _ = (powMod invOmega d * (powMod omega d * powMod omega (128 - d))) % q := by
          rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod]
    _ = ((powMod omega d * powMod invOmega d) * powMod omega (128 - d)) % q := by
          rw [← Nat.mul_assoc, Nat.mul_comm (powMod invOmega d)]
    _ = ((powMod omega d * powMod invOmega d) % q * (powMod omega (128 - d) % q)) % q := by
          rw [Nat.mul_mod]
    _ = (1 * powMod omega (128 - d)) % q := by
          rw [powMod_mul_inv, powMod_mod]
    _ = powMod omega (128 - d) := by
          rw [Nat.one_mul, powMod_mod]

private theorem powMod_gcd_eq_one (a : Nat) :
    ∀ x y : Nat, powMod a x = 1 → powMod a y = 1 → powMod a (Nat.gcd x y) = 1 := by
  intro x
  induction x using Nat.strongRecOn with
  | ind x ih =>
    intro y hx hy
    by_cases hx0 : x = 0
    · subst hx0
      simpa [Nat.gcd_zero_left] using hy
    · rw [Nat.gcd_rec]
      apply ih (y % x) (Nat.mod_lt y (Nat.pos_of_ne_zero hx0)) x _ hx
      have hdiv : y = x * (y / x) + y % x := (Nat.div_add_mod y x).symm
      have h1 : powMod a y = (powMod a (x * (y / x)) * powMod a (y % x)) % q := by
        conv => lhs; rw [hdiv]
        exact powMod_add a (x * (y / x)) (y % x)
      rw [hy, powMod_mul, hx, powMod_one, Nat.one_mul, powMod_mod] at h1
      exact h1.symm

private theorem dvd_64_of_dvd_128_lt (g : Nat) (h128 : g ∣ 128) (hlt : g < 128) : g ∣ 64 := by
  rcases h128 with ⟨k, hk⟩
  have hk_ne_zero : k ≠ 0 := by
    intro h0; subst h0; omega
  have hk_ne_one : k ≠ 1 := by
    intro h1; subst h1; omega
  have h2dvd : 2 ∣ k := by
    by_cases hodd : k % 2 = 0
    · exact Nat.dvd_of_mod_eq_zero hodd
    · have hcop : Nat.Coprime 2 k := by
        unfold Nat.Coprime
        have : k % 2 = 1 := by omega
        rw [Nat.gcd_rec, this]
        rfl
      have hkp : Nat.Coprime (2^7) k := hcop.pow_left 7
      have hkdvd : k ∣ 2^7 := ⟨g, by rw [Nat.mul_comm]; exact hk⟩
      have hk1 : k ∣ 1 := by
        have := Nat.dvd_gcd (Nat.dvd_refl k) hkdvd
        rw [Nat.gcd_comm, hkp] at this
        exact this
      have : k ≤ 1 := Nat.le_of_dvd (by decide) hk1
      omega
  rcases h2dvd with ⟨k', hk'⟩
  refine ⟨k', ?_⟩
  have hmul : 2 * (g * k') = 128 := by
    rw [← Nat.mul_assoc, Nat.mul_comm 2 g, Nat.mul_assoc, ← hk']
    exact hk.symm
  omega

private theorem powMod_omega_ne_one (d : Nat) (hd0 : 0 < d) (hd : d < 128) :
    powMod omega d ≠ 1 := by
  intro heq
  let g := Nat.gcd d 128
  have hg1 : powMod omega g = 1 := powMod_gcd_eq_one omega d 128 heq powMod_omega_128
  have hgdvd128 : g ∣ 128 := Nat.gcd_dvd_right d 128
  have hgle : g ≤ d := Nat.gcd_le_left 128 hd0
  have hglt : g < 128 := Nat.lt_of_le_of_lt hgle hd
  have hgdvd64 : g ∣ 64 := dvd_64_of_dvd_128_lt g hgdvd128 hglt
  rcases hgdvd64 with ⟨k, hk⟩
  have h64 : powMod omega 64 = 1 := by
    rw [hk, powMod_mul, hg1, powMod_one]
  rw [powMod_omega_64] at h64
  omega

private theorem powMod_omega_pos (d : Nat) : 0 < powMod omega d := by
  by_cases h0 : powMod omega d = 0
  · have h1 := powMod_mul_inv d
    rw [h0, Nat.zero_mul] at h1
    exact absurd h1 (by decide)
  · omega

private theorem no_small_divisor_q :
    ∀ k : Fin 58, 2 ≤ k.1 → q % k.1 ≠ 0 := by
  decide

private theorem coprime_q_of_lt (a : Nat) (ha0 : 0 < a) (ha : a < q) :
    Nat.Coprime q a := by
  unfold Nat.Coprime
  let d := Nat.gcd q a
  have hd_pos : 0 < d := Nat.gcd_pos_of_pos_left a q_pos
  have hd_le_a : d ≤ a := Nat.gcd_le_right q ha0
  have hd_lt_q : d < q := Nat.lt_of_le_of_lt hd_le_a ha
  by_cases h1 : d = 1
  · exact h1
  · exfalso
    have hd_ge2 : 2 ≤ d := by omega
    have hdvd : d ∣ q := Nat.gcd_dvd_left q a
    rcases hdvd with ⟨e, he⟩
    have he_ge2 : 2 ≤ e := by
      have : d * 1 < d * e := by rw [← he, Nat.mul_one]; exact hd_lt_q
      have : 1 < e := Nat.lt_of_mul_lt_mul_left this
      omega
    by_cases hde : d < 58
    · have hmod : q % d = 0 := Nat.mod_eq_zero_of_dvd ⟨e, he⟩
      exact no_small_divisor_q ⟨d, hde⟩ hd_ge2 hmod
    · have he_lt58 : e < 58 := by
        by_cases h58 : e < 58
        · exact h58
        · exfalso
          have hmul : 58 * 58 ≤ d * e := Nat.mul_le_mul (by omega) (by omega)
          have hq : q = 3329 := rfl
          omega
      have hmod : q % e = 0 := Nat.mod_eq_zero_of_dvd ⟨d, by rw [Nat.mul_comm]; exact he⟩
      exact no_small_divisor_q ⟨e, he_lt58⟩ he_ge2 hmod

private theorem sumMod_congr (n : Nat) (g h : Nat -> Nat)
    (hgh : ∀ k, k < n → g k % q = h k % q) :
    sumMod n g = sumMod n h := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumMod]
    rw [ih (fun k hk => hgh k (Nat.lt_succ_of_lt hk))]
    rw [Nat.add_mod, hgh n (Nat.lt_succ_self n), ← Nat.add_mod]

private theorem sumMod_zero (n : Nat) : sumMod n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumMod, ih]

private theorem sumMod_const_one (n : Nat) : sumMod n (fun _ => 1) = n % q := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumMod, ih]
    rw [Nat.add_mod, Nat.mod_mod, ← Nat.add_mod]

private theorem sumMod_mul_left (n a : Nat) (g : Nat -> Nat) :
    sumMod n (fun k => (a * g k) % q) = (a * sumMod n g) % q := by
  induction n with
  | zero => simp [sumMod]
  | succ n ih =>
    simp only [sumMod, ih]
    calc
      ((a * sumMod n g) % q + (a * g n) % q) % q
          = (a * sumMod n g + a * g n) % q := by
            rw [Nat.add_mod, Nat.mod_mod, Nat.mod_mod, ← Nat.add_mod]
      _ = (a * (sumMod n g + g n)) % q := by
            rw [Nat.mul_add]
      _ = (a * ((sumMod n g + g n) % q)) % q := by
            rw [Nat.mul_mod a ((sumMod n g + g n) % q), Nat.mod_mod, ← Nat.mul_mod]

private theorem sumMod_mul_right (n a : Nat) (g : Nat -> Nat) :
    sumMod n (fun k => (g k * a) % q) = (sumMod n g * a) % q := by
  have h1 : sumMod n (fun k => (g k * a) % q) = sumMod n (fun k => (a * g k) % q) :=
    sumMod_congr n _ _ (fun k _ => by rw [Nat.mul_comm])
  rw [h1, sumMod_mul_left, Nat.mul_comm]

private theorem sumMod_add (n : Nat) (g h : Nat -> Nat) :
    sumMod n (fun k => (g k + h k) % q) = (sumMod n g + sumMod n h) % q := by
  induction n with
  | zero => simp [sumMod]
  | succ n ih =>
    simp only [sumMod, ih]
    calc
      ((sumMod n g + sumMod n h) % q + (g n + h n) % q) % q
          = (sumMod n g + sumMod n h + (g n + h n)) % q := by
            rw [Nat.add_mod, Nat.mod_mod, Nat.mod_mod, ← Nat.add_mod]
      _ = ((sumMod n g + g n) + (sumMod n h + h n)) % q := by
            congr 1
            omega
      _ = ((sumMod n g + g n) % q + (sumMod n h + h n) % q) % q := by
            rw [Nat.add_mod]

private theorem sumMod_comm (m n : Nat) (F : Nat -> Nat -> Nat) :
    sumMod m (fun k => sumMod n (fun j => F k j)) =
      sumMod n (fun j => sumMod m (fun k => F k j)) := by
  induction m with
  | zero =>
    simp only [sumMod]
    exact (sumMod_zero n).symm
  | succ m ih =>
    simp only [sumMod, ih]
    rw [← sumMod_add]

private theorem sumMod_succ_left (n : Nat) (g : Nat -> Nat) :
    sumMod (n + 1) g = (g 0 + sumMod n (fun k => g (k + 1))) % q := by
  induction n with
  | zero =>
    simp [sumMod]
  | succ n ih =>
    simp only [sumMod] at ih ⊢
    rw [ih]
    calc
      ((g 0 + sumMod n (fun k => g (k + 1))) % q + g (n + 1)) % q
          = (g 0 + sumMod n (fun k => g (k + 1)) + g (n + 1)) % q := by
            rw [Nat.add_mod, Nat.mod_mod, ← Nat.add_mod]
      _ = (g 0 + (sumMod n (fun k => g (k + 1)) + g (n + 1))) % q := by
            rw [Nat.add_assoc]
      _ = (g 0 + (sumMod n (fun k => g (k + 1)) + g (n + 1)) % q) % q := by
            rw [Nat.add_mod (g 0) ((sumMod n (fun k => g (k + 1)) + g (n + 1)) % q), Nat.mod_mod, ← Nat.add_mod]

private theorem sumMod_single (n i : Nat) (g : Nat -> Nat)
    (hi : i < n) (h0 : ∀ j, j < n → j ≠ i → g j % q = 0) :
    sumMod n g = g i % q := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [sumMod]
    by_cases hin : i = n
    · subst hin
      have hzero : sumMod i g = 0 := by
        rw [sumMod_congr i g (fun _ => 0) (fun j hj => by
          rw [h0 j (Nat.lt_succ_of_lt hj) (Nat.ne_of_lt hj)]
          rfl)]
        exact sumMod_zero i
      rw [hzero, Nat.zero_add]
    · have hi' : i < n := by omega
      have hgn : g n % q = 0 := h0 n (Nat.lt_succ_self n) (Ne.symm hin)
      rw [Nat.add_mod, hgn, Nat.add_zero, Nat.mod_mod, sumMod_mod_self]
      exact ih hi' (fun j hj hji => h0 j (Nat.lt_succ_of_lt hj) hji)

private theorem sumMod_geom_zero (d : Nat) (hd0 : 0 < d) (hd : d < 128) :
    sumMod 128 (fun k => powMod (powMod omega d) k) = 0 := by
  let r := powMod omega d
  let S := sumMod 128 (fun k => powMod r k)
  change S = 0
  have hr128 : powMod r 128 = 1 := by
    calc
      powMod r 128 = powMod omega (d * 128) := (powMod_mul omega d 128).symm
      _ = powMod omega (128 * d) := by rw [Nat.mul_comm]
      _ = powMod (powMod omega 128) d := powMod_mul omega 128 d
      _ = powMod 1 d := by rw [powMod_omega_128]
      _ = 1 := powMod_one d
  have h129a : sumMod 129 (fun k => powMod r k) = (S + 1) % q := by
    change (S + powMod r 128) % q = (S + 1) % q
    rw [hr128]
  have h129b : sumMod 129 (fun k => powMod r k) = (1 + (r * S) % q) % q := by
    rw [sumMod_succ_left]
    have hshift : sumMod 128 (fun k => powMod r (k + 1)) = (r * S) % q :=
      sumMod_mul_left 128 r (fun k => powMod r k)
    rw [hshift]
    rfl
  have hEq1 : (S + 1) % q = (r * S + 1) % q := by
    rw [← h129a, h129b, Nat.add_comm 1, Nat.add_mod, Nat.mod_mod, ← Nat.add_mod]
  have hEq : (r * S) % q = S % q := by
    have hq : q = 3329 := rfl
    rw [hq] at hEq1 ⊢
    omega
  have hr_pos : 0 < r := powMod_omega_pos d
  have hr_ne1 : r ≠ 1 := powMod_omega_ne_one d hd0 hd
  have hr_lt : r < q := powMod_lt omega d
  have hrm1_pos : 0 < r - 1 := by omega
  have hrm1_lt : r - 1 < q := by omega
  have hMulZero : ((r - 1) * S) % q = 0 := by
    have hsum : (r - 1) * S + S = r * S := by
      have h1 : (r - 1) * S + 1 * S = (r - 1 + 1) * S := (Nat.add_mul (r - 1) 1 S).symm
      rw [Nat.one_mul, Nat.sub_add_cancel hr_pos] at h1
      exact h1
    have hmod : ((r - 1) * S + S) % q = S % q := by rw [hsum, hEq]
    have hq : q = 3329 := rfl
    rw [hq] at hmod ⊢
    omega
  have hdvd : q ∣ (r - 1) * S := Nat.dvd_of_mod_eq_zero hMulZero
  have hcop : Nat.Coprime q (r - 1) := coprime_q_of_lt (r - 1) hrm1_pos hrm1_lt
  have hdvdS : q ∣ S := hcop.dvd_of_dvd_mul_left hdvd
  have hSlt : S < q := sumMod_lt 128 _
  exact Nat.eq_zero_of_dvd_of_lt hdvdS hSlt

private theorem ortho_eq (i : Nat) :
    sumMod 128 (fun k => (powMod omega (i * k) * powMod invOmega (i * k)) % q) = 128 := by
  have h1 : sumMod 128 (fun k => (powMod omega (i * k) * powMod invOmega (i * k)) % q) =
      sumMod 128 (fun _ => 1) :=
    sumMod_congr 128 _ _ (fun k _ => by
      rw [powMod_mul_inv (i * k)])
  rw [h1, sumMod_const_one]
  decide

private theorem ortho_ne (i j : Nat) (hi : i < 128) (hj : j < 128) (hne : j ≠ i) :
    sumMod 128 (fun k => (powMod omega (j * k) * powMod invOmega (i * k)) % q) = 0 := by
  have h1 : sumMod 128 (fun k => (powMod omega (j * k) * powMod invOmega (i * k)) % q) =
      sumMod 128 (fun k => powMod ((powMod omega j * powMod invOmega i) % q) k) :=
    sumMod_congr 128 _ _ (fun k _ => by
      rw [powMod_omega_mul_invOmega])
  rw [h1]
  by_cases hlt : i < j
  · let d := j - i
    have hd0 : 0 < d := by omega
    have hd : d < 128 := by omega
    have hj_eq : j = i + d := by omega
    have hr : (powMod omega j * powMod invOmega i) % q = powMod omega d := by
      rw [hj_eq, powMod_add]
      calc
        ((powMod omega i * powMod omega d) % q * powMod invOmega i) % q
            = (powMod omega i * powMod omega d * powMod invOmega i) % q := by
              rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod]
        _ = ((powMod omega i * powMod invOmega i) * powMod omega d) % q := by
              rw [Nat.mul_right_comm]
        _ = ((powMod omega i * powMod invOmega i) % q * (powMod omega d % q)) % q := by
              rw [Nat.mul_mod]
        _ = (1 * powMod omega d) % q := by rw [powMod_mul_inv, powMod_mod]
        _ = powMod omega d := by rw [Nat.one_mul, powMod_mod]
    rw [hr]
    exact sumMod_geom_zero d hd0 hd
  · let d' := i - j
    have hd'0 : 0 < d' := by omega
    have hd' : d' < 128 := by omega
    have hi_eq : i = j + d' := by omega
    have hr : (powMod omega j * powMod invOmega i) % q = powMod omega (128 - d') := by
      rw [hi_eq, powMod_add]
      calc
        (powMod omega j * ((powMod invOmega j * powMod invOmega d') % q)) % q
            = (powMod omega j * (powMod invOmega j * powMod invOmega d')) % q := by
              rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod]
        _ = ((powMod omega j * powMod invOmega j) * powMod invOmega d') % q := by
              rw [Nat.mul_assoc]
        _ = ((powMod omega j * powMod invOmega j) % q * (powMod invOmega d' % q)) % q := by
              rw [Nat.mul_mod]
        _ = (1 * powMod invOmega d') % q := by rw [powMod_mul_inv, powMod_mod]
        _ = powMod invOmega d' := by rw [Nat.one_mul, powMod_mod]
        _ = powMod omega (128 - d') := powMod_invOmega_eq_omega_sub d' (Nat.le_of_lt hd')
    rw [hr]
    exact sumMod_geom_zero (128 - d') (by omega) (by omega)

end AutoprizeProof

open Autoprize AutoprizeProof

theorem solution : Autoprize.Statement := by
  intro f i
  unfold intt ntt
  have hinner :
      sumMod 128 (fun k =>
        if hk : k < 128 then
          (sumMod 128 (fun j =>
            if hj : j < 128 then (f ⟨j, hj⟩ * powMod omega (j * k)) % q else 0) *
            powMod invOmega (i.1 * k)) % q
        else 0) =
      sumMod 128 (fun k =>
        sumMod 128 (fun j =>
          if hj : j < 128 then
            (f ⟨j, hj⟩ * ((powMod omega (j * k) * powMod invOmega (i.1 * k)) % q)) % q
          else 0)) := by
    apply sumMod_congr
    intro k hk
    rw [dite_eq_left hk]
    rw [Nat.mod_mod, ← sumMod_mul_right, sumMod_mod_self]
    apply sumMod_congr
    intro j hj
    rw [dite_eq_left hj, dite_eq_left hj]
    calc
      ((f ⟨j, hj⟩ * powMod omega (j * k)) % q * powMod invOmega (i.1 * k)) % q % q
          = ((f ⟨j, hj⟩ * powMod omega (j * k)) % q * powMod invOmega (i.1 * k)) % q :=
            Nat.mod_mod _ _
      _ = (f ⟨j, hj⟩ * powMod omega (j * k) * powMod invOmega (i.1 * k)) % q := by
            rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod]
      _ = (f ⟨j, hj⟩ * (powMod omega (j * k) * powMod invOmega (i.1 * k))) % q := by
            rw [Nat.mul_assoc]
      _ = (f ⟨j, hj⟩ * ((powMod omega (j * k) * powMod invOmega (i.1 * k)) % q)) % q := by
            rw [Nat.mul_mod (f ⟨j, hj⟩) ((powMod omega (j * k) * powMod invOmega (i.1 * k)) % q),
                Nat.mod_mod, ← Nat.mul_mod]
      _ = (f ⟨j, hj⟩ * ((powMod omega (j * k) * powMod invOmega (i.1 * k)) % q)) % q % q :=
            (Nat.mod_mod _ _).symm
  rw [hinner, sumMod_comm]
  have hsingle :
      sumMod 128 (fun j =>
        sumMod 128 (fun k =>
          if hj : j < 128 then
            (f ⟨j, hj⟩ * ((powMod omega (j * k) * powMod invOmega (i.1 * k)) % q)) % q
          else 0)) =
      (f i * 128) % q := by
    have hpull :
        sumMod 128 (fun j =>
          sumMod 128 (fun k =>
            if hj : j < 128 then
              (f ⟨j, hj⟩ * ((powMod omega (j * k) * powMod invOmega (i.1 * k)) % q)) % q
            else 0)) =
        sumMod 128 (fun j =>
          if hj : j < 128 then
            (f ⟨j, hj⟩ *
              sumMod 128 (fun k => (powMod omega (j * k) * powMod invOmega (i.1 * k)) % q)) % q
          else 0) := by
      apply sumMod_congr
      intro j hj
      rw [dite_eq_left hj]
      have hconst :
          sumMod 128 (fun k =>
            if hj' : j < 128 then
              (f ⟨j, hj'⟩ * ((powMod omega (j * k) * powMod invOmega (i.1 * k)) % q)) % q
            else 0) =
          sumMod 128 (fun k =>
            (f ⟨j, hj⟩ * ((powMod omega (j * k) * powMod invOmega (i.1 * k)) % q)) % q) :=
        sumMod_congr 128 _ _ (fun k _ => by rw [dite_eq_left hj])
      rw [hconst, sumMod_mul_left, Nat.mod_mod]
    rw [hpull]
    have hdiag := sumMod_single 128 i.1
      (fun j =>
        if hj : j < 128 then
          (f ⟨j, hj⟩ *
            sumMod 128 (fun k => (powMod omega (j * k) * powMod invOmega (i.1 * k)) % q)) % q
        else 0)
      i.2
      (fun j hj hne => by
        rw [dite_eq_left hj, ortho_ne i.1 j i.2 hj hne]
        simp)
    rw [hdiag, dite_eq_left i.2, ortho_eq i.1, Nat.mod_mod]
  rw [hsingle]
  calc
    (inv128 * ((f i * 128) % q)) % q
        = (inv128 * (f i * 128)) % q := by
          rw [Nat.mul_mod inv128 ((f i * 128) % q), Nat.mod_mod, ← Nat.mul_mod]
    _ = ((inv128 * 128) * f i) % q := by
          rw [Nat.mul_comm (f i) 128, ← Nat.mul_assoc]
    _ = ((inv128 * 128) % q * (f i % q)) % q := by
          rw [Nat.mul_mod]
    _ = (1 * (f i % q)) % q := by
          rw [inv128_mul_128]
    _ = f i % q := by
          rw [Nat.one_mul, Nat.mod_mod]
