-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: jrobert1430-cyber (proof #100)

import Spec
open Autoprize

private theorem sumInt_congr (n : Nat) (f g : Nat → Int)
    (h : ∀ k, k < n → f k = g k) : sumInt n f = sumInt n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [sumInt]
      rw [ih (fun k hk => h k (Nat.lt_succ_of_lt hk)), h n (Nat.lt_succ_self n)]

private theorem sumInt_mod_congr (n : Nat) (f g : Nat → Int)
    (h : ∀ k, k < n → f k % q = g k % q) : sumInt n f % q = sumInt n g % q := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [sumInt]
      rw [Int.add_emod, ih (fun k hk => h k (Nat.lt_succ_of_lt hk)),
          h n (Nat.lt_succ_self n), ← Int.add_emod]

private theorem sumInt_add (n : Nat) (f g : Nat → Int) :
    sumInt n (fun k => f k + g k) = sumInt n f + sumInt n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [sumInt, ih]
      omega

private theorem sumInt_neg (n : Nat) (f : Nat → Int) :
    sumInt n (fun k => -f k) = -sumInt n f := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [sumInt, ih]
      omega

private theorem sumInt_mul_left (n : Nat) (c : Int) (f : Nat → Int) :
    c * sumInt n f = sumInt n (fun k => c * f k) := by
  induction n with
  | zero => simp only [sumInt, Int.mul_zero]
  | succ n ih =>
      simp only [sumInt, Int.mul_add, ih]

private theorem sumInt_mul_right (n : Nat) (f : Nat → Int) (c : Int) :
    sumInt n f * c = sumInt n (fun k => f k * c) := by
  induction n with
  | zero => simp only [sumInt, Int.zero_mul]
  | succ n ih =>
      simp only [sumInt, Int.add_mul, ih]

private theorem sumInt_zero (n : Nat) : sumInt n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumInt, ih, Int.add_zero]

private theorem sumInt_swap (m n : Nat) (f : Nat → Nat → Int) :
    sumInt m (fun i => sumInt n (fun j => f i j)) =
    sumInt n (fun j => sumInt m (fun i => f i j)) := by
  induction m with
  | zero =>
      simp only [sumInt]
      exact (sumInt_zero n).symm
  | succ m ihm =>
      simp only [sumInt, ihm, ← sumInt_add]

private theorem sumInt_single (n a : Nat) (ha : a < n) (f : Nat → Int)
    (h0 : ∀ k, k < n → k ≠ a → f k = 0) : sumInt n f = f a := by
  induction n with
  | zero => omega
  | succ n ih =>
      simp only [sumInt]
      by_cases han : a = n
      · subst han
        have hz : sumInt a f = 0 := by
          rw [sumInt_congr a f (fun _ => 0) (fun k hk => h0 k (Nat.lt_succ_of_lt hk) (by omega))]
          exact sumInt_zero a
        rw [hz, Int.zero_add]
      · have halt : a < n := by omega
        rw [ih halt (fun k hk hne => h0 k (Nat.lt_succ_of_lt hk) hne),
            h0 n (Nat.lt_succ_self n) (Ne.symm han), Int.add_zero]

private theorem sumInt_split (a b : Nat) (f : Nat → Int) :
    sumInt (a + b) f = sumInt a f + sumInt b (fun t => f (a + t)) := by
  induction b with
  | zero => simp only [Nat.add_zero, sumInt, Int.add_zero]
  | succ b ih =>
      have heq : a + (b + 1) = (a + b) + 1 := by omega
      rw [heq]
      simp only [sumInt, ih]
      omega

private def delta (i n : Nat) : Int :=
  if n % 256 = i then 1 else if n % 256 = i + 128 then -1 else 0

private def polyMulInt (a b : Poly) (i : Fin 128) : Int :=
  sumInt 128 (fun j =>
    sumInt 128 (fun k =>
      if hj : j < 128 then
        if hk : k < 128 then a ⟨j, hj⟩ * b ⟨k, hk⟩ * delta i.1 (j + k) else 0
      else 0))

private theorem polyMul_eq_polyMulInt (a b : Poly) (i : Fin 128) :
    polyMul a b i = polyMulInt a b i % q := by
  unfold polyMul polyMulInt
  dsimp only
  have hS :
      sumInt 128 (fun j =>
        sumInt 128 (fun k =>
          if hj : j < 128 then
            if hk : k < 128 then a ⟨j, hj⟩ * b ⟨k, hk⟩ * delta i.1 (j + k) else 0
          else 0)) =
      sumInt (i.1 + 1) (fun j =>
        sumInt 128 (fun k =>
          if hj : j < 128 then
            if hk : k < 128 then a ⟨j, hj⟩ * b ⟨k, hk⟩ * delta i.1 (j + k) else 0
          else 0)) +
      sumInt (127 - i.1) (fun t =>
        sumInt 128 (fun k =>
          if hj : i.1 + 1 + t < 128 then
            if hk : k < 128 then a ⟨i.1 + 1 + t, hj⟩ * b ⟨k, hk⟩ * delta i.1 (i.1 + 1 + t + k) else 0
          else 0)) := by
    have htmp := sumInt_split (i.1 + 1) (127 - i.1) (fun j =>
      sumInt 128 (fun k =>
        if hj : j < 128 then
          if hk : k < 128 then a ⟨j, hj⟩ * b ⟨k, hk⟩ * delta i.1 (j + k) else 0
        else 0))
    have heq : (i.1 + 1) + (127 - i.1) = 128 := by omega
    rw [heq] at htmp
    exact htmp
  rw [hS]
  have hpos :
      sumInt (i.1 + 1) (fun j =>
        sumInt 128 (fun k =>
          if hj : j < 128 then
            if hk : k < 128 then a ⟨j, hj⟩ * b ⟨k, hk⟩ * delta i.1 (j + k) else 0
          else 0)) =
      sumInt (i.1 + 1) (fun j =>
        if hj : j < 128 then
          if hm : i.1 - j < 128 then a ⟨j, hj⟩ * b ⟨i.1 - j, hm⟩ else 0
        else 0) := by
    apply sumInt_congr
    intro j hj
    have hj128 : j < 128 := by omega
    have hm128 : i.1 - j < 128 := by omega
    rw [sumInt_single 128 (i.1 - j) hm128]
    · simp only [hj128, hm128, dite_true, delta]
      have hsum : (j + (i.1 - j)) % 256 = i.1 := by omega
      simp [hsum]
    · intro k hk hne
      simp only [hj128, hk, dite_true, delta]
      have h1 : (j + k) % 256 ≠ i.1 := by omega
      have h2 : (j + k) % 256 ≠ i.1 + 128 := by omega
      simp [h1, h2]
  have hneg :
      sumInt (127 - i.1) (fun t =>
        sumInt 128 (fun k =>
          if hj : i.1 + 1 + t < 128 then
            if hk : k < 128 then a ⟨i.1 + 1 + t, hj⟩ * b ⟨k, hk⟩ * delta i.1 (i.1 + 1 + t + k) else 0
          else 0)) =
      -sumInt (127 - i.1) (fun t =>
        if hj : i.1 + 1 + t < 128 then
          if hm : 128 + i.1 - (i.1 + 1 + t) < 128 then
            a ⟨i.1 + 1 + t, hj⟩ * b ⟨128 + i.1 - (i.1 + 1 + t), hm⟩
          else 0
        else 0) := by
    rw [← sumInt_neg]
    apply sumInt_congr
    intro t ht
    have hj128 : i.1 + 1 + t < 128 := by omega
    have hm128 : 128 + i.1 - (i.1 + 1 + t) < 128 := by omega
    rw [sumInt_single 128 (128 + i.1 - (i.1 + 1 + t)) hm128]
    · simp only [hj128, hm128, dite_true, delta]
      have h1 : (i.1 + 1 + t + (128 + i.1 - (i.1 + 1 + t))) % 256 ≠ i.1 := by omega
      have h2 : (i.1 + 1 + t + (128 + i.1 - (i.1 + 1 + t))) % 256 = i.1 + 128 := by omega
      simp [h1, h2]
    · intro k hk hne
      simp only [hj128, hk, dite_true, delta]
      have h1 : (i.1 + 1 + t + k) % 256 ≠ i.1 := by omega
      have h2 : (i.1 + 1 + t + k) % 256 ≠ i.1 + 128 := by omega
      simp [h1, h2]
  rw [hpos, hneg]
  exact congrArg (· % q) (by omega)

private theorem polyMulInt_mod_left (a a' b : Poly) (ha : ∀ i, a i % q = a' i % q) (i : Fin 128) :
    polyMulInt a b i % q = polyMulInt a' b i % q := by
  unfold polyMulInt
  apply sumInt_mod_congr; intro j hj
  apply sumInt_mod_congr; intro k hk
  simp only [hj, hk, dite_true]
  rw [Int.mul_emod (a ⟨j, hj⟩ * b ⟨k, hk⟩), Int.mul_emod (a ⟨j, hj⟩), ha ⟨j, hj⟩,
      ← Int.mul_emod (a' ⟨j, hj⟩), ← Int.mul_emod]

private theorem polyMulInt_mod_right (a b b' : Poly) (hb : ∀ i, b i % q = b' i % q) (i : Fin 128) :
    polyMulInt a b i % q = polyMulInt a b' i % q := by
  unfold polyMulInt
  apply sumInt_mod_congr; intro j hj
  apply sumInt_mod_congr; intro k hk
  simp only [hj, hk, dite_true]
  rw [Int.mul_emod (a ⟨j, hj⟩ * b ⟨k, hk⟩), Int.mul_emod (a ⟨j, hj⟩), hb ⟨k, hk⟩,
      ← Int.mul_emod (a ⟨j, hj⟩), ← Int.mul_emod]

private theorem polyMul_comm (a b : Poly) : polyMul a b = polyMul b a := by
  funext i
  rw [polyMul_eq_polyMulInt, polyMul_eq_polyMulInt]
  apply congrArg (· % q)
  unfold polyMulInt
  rw [sumInt_swap]
  apply sumInt_congr; intro k hk
  apply sumInt_congr; intro j hj
  simp only [hj, hk, dite_true]
  rw [Nat.add_comm k j, Int.mul_comm (a ⟨j, hj⟩) (b ⟨k, hk⟩)]

private theorem polyMul_add_left (a b c : Poly) :
    polyMul (polyAdd a b) c = polyAdd (polyMul a c) (polyMul b c) := by
  funext i
  rw [polyMul_eq_polyMulInt]
  simp only [polyAdd]
  rw [polyMul_eq_polyMulInt, polyMul_eq_polyMulInt]
  have hmod : polyMulInt (polyAdd a b) c i % q =
              polyMulInt (fun x => a x + b x) c i % q := by
    apply polyMulInt_mod_left
    intro x; exact Int.emod_emod _ _
  rw [hmod, ← Int.add_emod]
  apply congrArg (· % q)
  unfold polyMulInt
  rw [← sumInt_add]
  apply sumInt_congr; intro j hj
  rw [← sumInt_add]
  apply sumInt_congr; intro k hk
  simp only [hj, hk, dite_true]
  rw [Int.add_mul, Int.add_mul]

private theorem polyMul_add_right (a b c : Poly) :
    polyMul a (polyAdd b c) = polyAdd (polyMul a b) (polyMul a c) := by
  rw [polyMul_comm a, polyMul_add_left, polyMul_comm b, polyMul_comm c]

private theorem sum_delta_mul (i m l : Nat) (hi : i < 128) (hl : l < 128) :
    sumInt 128 (fun u => delta u m * delta i (u + l)) = delta i (m + l) := by
  have hm : m % 128 < 128 := Nat.mod_lt m (by omega)
  rw [sumInt_single 128 (m % 128) hm]
  · unfold delta
    by_cases h1 : m % 256 = m % 128
    · have hlt : m % 256 < 128 := by omega
      simp only [h1, ↓reduceIte, Int.one_mul]
      have hmod : (m % 128 + l) % 256 = (m + l) % 256 := by omega
      rw [hmod]
    · have h2 : m % 256 = m % 128 + 128 := by omega
      simp only [h1, h2, ↓reduceIte]
      by_cases ha : (m % 128 + l) % 256 = i
      · have hb1 : (m + l) % 256 ≠ i := by omega
        have hb2 : (m + l) % 256 = i + 128 := by omega
        simp [ha, hb1, hb2]
      · by_cases ha2 : (m % 128 + l) % 256 = i + 128
        · have hb1 : (m + l) % 256 = i := by omega
          simp [ha, ha2, hb1]
        · have hb1 : (m + l) % 256 ≠ i := by omega
          have hb2 : (m + l) % 256 ≠ i + 128 := by omega
          simp [ha, ha2, hb1, hb2]
  · intro u hu hne
    unfold delta
    have h1 : m % 256 ≠ u := by omega
    have h2 : m % 256 ≠ u + 128 := by omega
    simp [h1, h2]

private theorem polyMulInt_assoc (a b c : Poly) (i : Fin 128) :
    polyMulInt (fun u => polyMulInt a b u) c i =
    polyMulInt a (fun u => polyMulInt b c u) i := by
  have hL :
      polyMulInt (fun u => polyMulInt a b u) c i =
      sumInt 128 (fun j => sumInt 128 (fun k => sumInt 128 (fun l =>
        if hj : j < 128 then if hk : k < 128 then if hl : l < 128 then
          a ⟨j, hj⟩ * b ⟨k, hk⟩ * c ⟨l, hl⟩ * delta i.1 (j + k + l)
        else 0 else 0 else 0))) := by
    have hstep1 :
        polyMulInt (fun u => polyMulInt a b u) c i =
        sumInt 128 (fun u => sumInt 128 (fun l =>
          if hu : u < 128 then if hl : l < 128 then
            sumInt 128 (fun j => sumInt 128 (fun k =>
              if hj : j < 128 then if hk : k < 128 then
                a ⟨j, hj⟩ * b ⟨k, hk⟩ * c ⟨l, hl⟩ * (delta u (j + k) * delta i.1 (u + l))
              else 0 else 0))
          else 0 else 0)) := by
      unfold polyMulInt
      apply sumInt_congr; intro u hu
      apply sumInt_congr; intro l hl
      simp only [hu, hl, dite_true]
      rw [sumInt_mul_right, sumInt_mul_right]
      apply sumInt_congr; intro j hj
      rw [sumInt_mul_right, sumInt_mul_right]
      apply sumInt_congr; intro k hk
      simp only [hj, hk, dite_true]
      ac_rfl
    rw [hstep1, sumInt_swap 128 128]
    have h1 :
        sumInt 128 (fun l => sumInt 128 (fun u =>
          if hu : u < 128 then if hl : l < 128 then
            sumInt 128 (fun j => sumInt 128 (fun k =>
              if hj : j < 128 then if hk : k < 128 then
                a ⟨j, hj⟩ * b ⟨k, hk⟩ * c ⟨l, hl⟩ * (delta u (j + k) * delta i.1 (u + l))
              else 0 else 0))
          else 0 else 0)) =
        sumInt 128 (fun l => sumInt 128 (fun j => sumInt 128 (fun k =>
          if hj : j < 128 then if hk : k < 128 then if hl : l < 128 then
            a ⟨j, hj⟩ * b ⟨k, hk⟩ * c ⟨l, hl⟩ * delta i.1 (j + k + l)
          else 0 else 0 else 0))) := by
      apply sumInt_congr; intro l hl
      rw [sumInt_congr 128 _ (fun u =>
        sumInt 128 (fun j => sumInt 128 (fun k =>
          if hj : j < 128 then if hk : k < 128 then
            a ⟨j, hj⟩ * b ⟨k, hk⟩ * c ⟨l, hl⟩ * (delta u (j + k) * delta i.1 (u + l))
          else 0 else 0))) (by intro u hu; simp [hu, hl])]
      rw [sumInt_swap]
      apply sumInt_congr; intro j hj
      rw [sumInt_swap]
      apply sumInt_congr; intro k hk
      simp only [hj, hk, hl, dite_true]
      rw [← sumInt_mul_left, sum_delta_mul i.1 (j + k) l i.2 hl]
    rw [h1, sumInt_swap]
    apply sumInt_congr; intro j _
    rw [sumInt_swap]
  have hR :
      polyMulInt a (fun u => polyMulInt b c u) i =
      sumInt 128 (fun j => sumInt 128 (fun k => sumInt 128 (fun l =>
        if hj : j < 128 then if hk : k < 128 then if hl : l < 128 then
          a ⟨j, hj⟩ * b ⟨k, hk⟩ * c ⟨l, hl⟩ * delta i.1 (j + k + l)
        else 0 else 0 else 0))) := by
    unfold polyMulInt
    apply sumInt_congr; intro j hj
    rw [sumInt_congr 128 _ (fun u =>
      sumInt 128 (fun k => sumInt 128 (fun l =>
        if hk : k < 128 then if hl : l < 128 then
          a ⟨j, hj⟩ * b ⟨k, hk⟩ * c ⟨l, hl⟩ * (delta u (k + l) * delta i.1 (u + j))
        else 0 else 0))) (by
          intro u hu
          simp only [hj, hu, dite_true]
          rw [sumInt_mul_left, sumInt_mul_right]
          apply sumInt_congr; intro k hk
          rw [sumInt_mul_left, sumInt_mul_right]
          apply sumInt_congr; intro l hl
          simp only [hk, hl, dite_true]
          rw [Nat.add_comm j u]
          ac_rfl)]
    rw [sumInt_swap]
    apply sumInt_congr; intro k hk
    rw [sumInt_swap]
    apply sumInt_congr; intro l hl
    simp only [hj, hk, hl, dite_true]
    rw [← sumInt_mul_left, sum_delta_mul i.1 (k + l) j i.2 hj]
    have hadd : k + l + j = j + k + l := by omega
    rw [hadd]
  rw [hL, hR]

private theorem polyMul_assoc (a b c : Poly) :
    polyMul (polyMul a b) c = polyMul a (polyMul b c) := by
  funext i
  rw [polyMul_eq_polyMulInt, polyMul_eq_polyMulInt]
  have hL : polyMulInt (polyMul a b) c i % q =
            polyMulInt (fun u => polyMulInt a b u) c i % q := by
    apply polyMulInt_mod_left
    intro u; rw [polyMul_eq_polyMulInt, Int.emod_emod]
  have hR : polyMulInt a (polyMul b c) i % q =
            polyMulInt a (fun u => polyMulInt b c u) i % q := by
    apply polyMulInt_mod_right
    intro u; rw [polyMul_eq_polyMulInt, Int.emod_emod]
  rw [hL, hR, polyMulInt_assoc]

private theorem polyAdd_comm (a b : Poly) : polyAdd a b = polyAdd b a := by
  funext i; simp only [polyAdd, Int.add_comm]

private theorem polyAdd_assoc (a b c : Poly) :
    polyAdd (polyAdd a b) c = polyAdd a (polyAdd b c) := by
  funext i
  simp only [polyAdd]
  rw [Int.emod_add_emod, Int.add_emod_emod, Int.add_assoc]

private theorem dot2_matVec2_eq
    (A : (Poly × Poly) × (Poly × Poly)) (s r : Poly × Poly) :
    dot2 (matVec2 A s) r = dot2 s (matVec2 (matT2 A) r) := by
  simp only [dot2, matVec2, matT2, polyMul_add_left, polyMul_add_right]
  have h1 : polyMul (polyMul A.1.1 s.1) r.1 = polyMul s.1 (polyMul A.1.1 r.1) := by
    rw [polyMul_comm A.1.1 s.1, polyMul_assoc]
  have h2 : polyMul (polyMul A.1.2 s.2) r.1 = polyMul s.2 (polyMul A.1.2 r.1) := by
    rw [polyMul_comm A.1.2 s.2, polyMul_assoc]
  have h3 : polyMul (polyMul A.2.1 s.1) r.2 = polyMul s.1 (polyMul A.2.1 r.2) := by
    rw [polyMul_comm A.2.1 s.1, polyMul_assoc]
  have h4 : polyMul (polyMul A.2.2 s.2) r.2 = polyMul s.2 (polyMul A.2.2 r.2) := by
    rw [polyMul_comm A.2.2 s.2, polyMul_assoc]
  rw [h1, h2, h3, h4]
  rw [polyAdd_assoc, ← polyAdd_assoc (polyMul s.2 (polyMul A.1.2 r.1)),
      polyAdd_comm (polyMul s.2 (polyMul A.1.2 r.1)), polyAdd_assoc, ← polyAdd_assoc]

private theorem dot2_vecAdd2_left (u1 u2 v : Poly × Poly) :
    dot2 (vecAdd2 u1 u2) v = polyAdd (dot2 u1 v) (dot2 u2 v) := by
  simp only [dot2, vecAdd2, polyMul_add_left]
  rw [polyAdd_assoc, ← polyAdd_assoc (polyMul u2.1 v.1),
      polyAdd_comm (polyMul u2.1 v.1), polyAdd_assoc, ← polyAdd_assoc]

private theorem dot2_vecAdd2_right (u v1 v2 : Poly × Poly) :
    dot2 u (vecAdd2 v1 v2) = polyAdd (dot2 u v1) (dot2 u v2) := by
  simp only [dot2, vecAdd2, polyMul_add_right]
  rw [polyAdd_assoc, ← polyAdd_assoc (polyMul u.1 v2.1),
      polyAdd_comm (polyMul u.1 v2.1), polyAdd_assoc, ← polyAdd_assoc]

private theorem mod_cancel (X Y Z M W : Int) :
    (((((X + Y) % q + Z) % q + M) % q) - ((X + W) % q)) % q =
    (M + ((Y + Z) % q - W) % q) % q := by
  have hL : (((((X + Y) % q + Z) % q + M) % q) - ((X + W) % q)) % q =
            (X + Y + Z + M - (X + W)) % q := by
    rw [Int.sub_emod, Int.emod_emod,
        Int.add_emod (((X + Y) % q + Z) % q), Int.emod_emod,
        Int.add_emod ((X + Y) % q), Int.emod_emod,
        ← Int.add_emod (X + Y), ← Int.add_emod (X + Y + Z),
        Int.emod_emod, ← Int.sub_emod]
  have hR : (M + ((Y + Z) % q - W) % q) % q = (M + (Y + Z - W)) % q := by
    rw [Int.add_emod, Int.emod_emod, Int.sub_emod, Int.emod_emod,
        ← Int.sub_emod, ← Int.add_emod]
  rw [hL, hR]
  congr 1
  omega

private theorem compress1_correct (mbit : Bool) (nval : Int)
    (hbound : -831 ≤ centered nval ∧ centered nval ≤ 831) :
    compress1 (((if mbit then halfQ else 0) + nval) % q) = mbit := by
  unfold centered at hbound
  dsimp only at hbound
  unfold compress1 q halfQ at *
  have hrm : 0 ≤ nval % 3329 ∧ nval % 3329 < 3329 :=
    ⟨Int.emod_nonneg nval (by decide), Int.emod_lt_of_pos nval (by decide)⟩
  have hr : nval % 3329 ≤ 831 ∨ nval % 3329 ≥ 2498 := by
    by_cases hgt : nval % 3329 > 1664
    · simp only [hgt, ↓reduceIte] at hbound; omega
    · simp only [hgt, ↓reduceIte] at hbound; omega
  cases mbit
  · simp only [Bool.false_eq_true, ↓reduceIte, Int.zero_add, Int.emod_emod]
    cases hr with
    | inl hlo =>
        have hd : ((nval % 3329) * 2 + 1664) / 3329 = 0 := by omega
        simp [hd]
    | inr hhi =>
        have hd : ((nval % 3329) * 2 + 1664) / 3329 = 2 := by omega
        simp [hd]
  · simp only [↓reduceIte, Int.emod_emod]
    have hadd : (1665 + nval) % 3329 = (1665 + nval % 3329) % 3329 := by
      rw [Int.add_emod 1665 (nval % 3329), Int.emod_emod, ← Int.add_emod]
    rw [hadd]
    cases hr with
    | inl hlo =>
        have hm : (1665 + nval % 3329) % 3329 = 1665 + nval % 3329 := Int.emod_eq_of_lt (by omega) (by omega)
        rw [hm]
        have hd : ((1665 + nval % 3329) * 2 + 1664) / 3329 = 1 := by omega
        simp [hd]
    | inr hhi =>
        have hm : (1665 + nval % 3329) % 3329 = nval % 3329 - 1664 := by omega
        rw [hm]
        have hd : ((nval % 3329 - 1664) * 2 + 1664) / 3329 = 1 := by omega
        simp [hd]

theorem solution : Statement := by
  intro A s e r e1 e2 m
  dsimp only
  intro hNoise i
  have hEq :
      polySub (polyAdd (polyAdd (dot2 (vecAdd2 (matVec2 A s) e) r) e2) (encodeMsg m))
              (dot2 s (vecAdd2 (matVec2 (matT2 A) r) e1)) i =
      (encodeMsg m i + polySub (polyAdd (dot2 e r) e2) (dot2 s e1) i) % q := by
    rw [dot2_vecAdd2_left, dot2_vecAdd2_right, dot2_matVec2_eq]
    simp only [polySub, polyAdd]
    exact mod_cancel (dot2 s (matVec2 (matT2 A) r) i) (dot2 e r i) (e2 i) (encodeMsg m i) (dot2 s e1 i)
  rw [hEq]
  exact compress1_correct (m i) (polySub (polyAdd (dot2 e r) e2) (dot2 s e1) i) (hNoise i)