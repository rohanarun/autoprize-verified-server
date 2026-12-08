-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #85)

import Spec

namespace ConvolutionProof
open Autoprize

private abbrev F := Fin 3329
private abbrev red (x : Nat) : F := Fin.ofNat 3329 x

private theorem redMod (x : Nat) : red (x % q) = red x := by
  apply Fin.ext
  exact Nat.mod_mod _ _

private theorem redAdd (x y : Nat) : red (x+y) = red x + red y := by
  apply Fin.ext
  exact Nat.add_mod _ _ _

private theorem redMul (x y : Nat) : red (x*y) = red x * red y := by
  apply Fin.ext
  exact Nat.mul_mod _ _ _

private theorem redPow (a e : Nat) : red (powMod a e) = red a ^ e := by
  induction e with
  | zero => rfl
  | succ e ih =>
    rw [powMod, redMod, redMul, ih, Fin.pow_succ, Fin.mul_comm]

private def total (n : Nat) (g : Nat → F) : F :=
  match n with
  | 0 => 0
  | n+1 => total n g + g n

private theorem redSum (n : Nat) (g : Nat → Nat) :
    red (sumMod n g) = total n (fun j => red (g j)) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sumMod, redMod, redAdd, ih, total]

private theorem powProduct (x : F) (a b : Nat) : x ^ (a*b) = (x^a)^b := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [Nat.mul_succ, Lean.Grind.Semiring.pow_add, ih, Fin.pow_succ]

private theorem sumCong (n : Nat) (f g : Nat → F) (h : ∀ j, j<n → f j = g j) :
    total n f = total n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total,total,ih (fun j hj => h j (by omega)),h n (by omega)]

private theorem zeroSum (n : Nat) : total n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [total,ih]; rfl

private theorem plusSum (n : Nat) (f g : Nat → F) :
    total n (fun j => f j + g j) = total n f + total n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [total,ih]; grind

private theorem timesSum (n : Nat) (f : Nat → F) (a : F) :
    total n (fun j => a * f j) = a * total n f := by
  induction n with
  | zero => simp only [total]; grind
  | succ n ih => simp only [total,ih]; grind

private theorem sumSwap (m n : Nat) (f : Nat → Nat → F) :
    total m (fun k => total n (f k)) = total n (fun j => total m (fun k => f k j)) := by
  induction m with
  | zero => change 0 = total n (fun _ => 0); rw [zeroSum]
  | succ m ih => simp only [total,ih]; rw [←plusSum]

private theorem splitSum (m n : Nat) (f : Nat → F) :
    total (m+n) f = total m f + total n (fun j => f (m+j)) := by
  induction n with
  | zero => simp [total]
  | succ n ih => rw [Nat.add_succ,total,ih,total]; grind

-- Geometric sum evaluated by seven doublings, to keep the 128 root
-- evaluations small enough to replay directly in Lean's kernel.
private def geom (m : Nat) (x : F) : F :=
  match m with
  | 0 => 1
  | m+1 => geom m x * (1 + x^(2^m))

private theorem geomEq (m : Nat) (x : F) :
    total (2^m) (fun k => x^k) = geom m x := by
  induction m with
  | zero => simp [geom,total]
  | succ m ih =>
    rw [Nat.pow_succ, Nat.mul_two, splitSum]
    simp only [Lean.Grind.Semiring.pow_add]
    rw [timesSum,ih,geom]; grind

private def coeff (f : Fin 128 → Nat) (j : Nat) : F :=
  if h : j < 128 then red (f ⟨j,h⟩) else 0

private theorem dot (n i : Nat) (a : F) :
    total n (fun j => if j=i then a else 0) = if i<n then a else 0 := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [total,ih]
    by_cases he : n=i <;> by_cases hl : i<n <;>
      simp [he,hl,show (i<n+1) ↔ (i<n ∨ n=i) by omega] <;> grind

private abbrev root : F := red zeta
private abbrev inverse : F := red invZeta
private abbrev scale : F := red inv128

-- A basis monomial of degree n survives the inverse transform only at n = i
-- or n = i + 128. In the latter case X^128 = -1 supplies the sign.
set_option maxRecDepth 8192 in
private theorem invTable : ∀ i : Fin 128, inverse^i.val = root^(256-i.val) := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 2000000 in
private theorem momentTable : ∀ d : Fin 256,
    scale * (root^d.val * geom 7 ((root^d.val)^2)) =
      if d.val = 0 then 1 else if d.val = 128 then -1 else 0 := by decide

private theorem periodic (e : Nat) : root^e = root^(e%256) := by
  calc
    root^e = root^(e%256 + 256*(e/256)) := congrArg _ (Nat.mod_add_div e 256).symm
    _ = root^(e%256) := by
      rw [Lean.Grind.Semiring.pow_add, powProduct, show root^256 = 1 by decide]
      rw [Lean.Grind.Semiring.one_pow]; grind

private def weight (i n k : Nat) : F :=
  scale * (root^((2*k+1)*n) * inverse^((2*k+1)*i))

private theorem kernel (i : Fin 128) (n : Nat) (hn : n < 255) :
    total 128 (weight i.val n) =
    if n=i.val then 1 else if n=i.val+128 then -1 else 0 := by
  let d := (n+(256-i.val))%256
  let u := root^d
  have hw (k : Nat) : weight i.val n k = scale * (u * ((u^2)^k)) := by
    unfold weight
    rw [Nat.mul_comm (2*k+1) n, Nat.mul_comm (2*k+1) i.val, powProduct, powProduct,
        ← Lean.Grind.CommSemiring.mul_pow, invTable, ← Lean.Grind.Semiring.pow_add,
        periodic (n+(256-i.val))]
    change scale * u^(2*k+1) = _
    rw [Fin.pow_succ, powProduct]; grind
  rw [funext hw, timesSum, timesSum]
  rw [geomEq 7 (u^2)]
  have table := momentTable ⟨d, Nat.mod_lt _ (by decide)⟩
  change scale*(u*geom 7 (u^2)) = (if d=0 then 1 else if d=128 then -1 else 0) at table
  rw [table]
  have h₀ : d=0 ↔ n=i.val := by dsimp [d]; omega
  have h₁ : d=128 ↔ n=i.val+128 := by dsimp [d]; omega
  simp only [h₀,h₁]

private def basis (k j : Nat) : F := root^((2*k+1)*j)

private theorem forward (f : Fin 128 → Nat) (k : Fin 128) :
    red (negacyclicNTT f k) = total 128 (fun j => coeff f j * basis k j) := by
  unfold negacyclicNTT
  rw [redSum]
  apply sumCong
  intro j hj
  simp only [hj,dite_eq_left,coeff,redMod,redMul,redPow,basis]

private theorem rightSum (n : Nat) (f : Nat → F) (w : F) :
    total n (fun j => f j * w) = total n f * w := by
  simpa [Fin.mul_comm w] using timesSum n f w

private theorem doubleProduct (n m : Nat) (u v : Nat → F) (w : F) :
    total n (fun j => total m (fun l => (u j * v l) * w)) = (total n u * total m v) * w := by
  simp only [rightSum, timesSum]

private abbrev term (f g : Fin 128 → Nat) (i k j l : Nat) :=
  (coeff f j * coeff g l) * weight i (j+l) k

private theorem expandOne (f g : Fin 128 → Nat) (i k : Fin 128) :
    scale * red (((negacyclicNTT f k * negacyclicNTT g k) % q *
      powMod invZeta ((2*k.val+1)*i.val)) % q) =
    total 128 (fun j => total 128 (term f g i k j)) := by
  simp only [redMod, redMul, redPow, forward]
  let u j := coeff f j * basis k.val j
  let v l := coeff g l * basis k.val l
  let w := scale * inverse^((2*k.val+1)*i.val)
  calc
    _ = (total 128 u * total 128 v) * w := by dsimp only [u,v,w]; grind
    _ = _ := by
      rw [←doubleProduct]
      apply sumCong
      intro j _
      apply sumCong
      intro l _
      simp only [u,v,w,term,weight,basis,Nat.mul_add,Lean.Grind.Semiring.pow_add]
      grind

private def spectral (f g : Fin 128 → Nat) (i : Fin 128) :=
  negacyclicINTT (fun k => (negacyclicNTT f k * negacyclicNTT g k) % q) i

private theorem expand (f g : Fin 128 → Nat) (i : Fin 128) :
    red (spectral f g i) =
    total 128 (fun j => total 128 (fun l => total 128 (fun k => term f g i k j l))) := by
  unfold spectral negacyclicINTT
  rw [redMod,redMul,redSum,←timesSum]
  calc
    _ = total 128 (fun k => total 128 (fun j => total 128 (term f g i k j))) := by
      apply sumCong
      intro k hk
      rw [dite_eq_left hk]
      exact expandOne f g i ⟨k,hk⟩
    _ = _ := by
      rw [sumSwap]
      apply sumCong
      intro j _
      exact sumSwap _ _ _

private def row (f g : Fin 128 → Nat) (i j : Nat) : F :=
  if j ≤ i then coeff f j * coeff g (i-j)
  else -(coeff f j * coeff g (128+i-j))

private theorem collapse (f g : Fin 128 → Nat) (i : Fin 128) (j : Nat) (hj : j<128) :
    total 128 (fun l => total 128 (fun k => term f g i k j l)) = row f g i j := by
  let c l := coeff f j * coeff g l
  have delta (l : Nat) (hl : l<128) : total 128 (fun k => term f g i k j l) =
      c l * (if j+l=i.val then 1 else if j+l=i.val+128 then -1 else 0) := by
    change total 128 (fun k => c l * weight i (j+l) k) = _
    rw [timesSum,kernel i (j+l) (by omega)]
  by_cases h : j ≤ i.val
  · calc
      _ = total 128 (fun l => if l=i.val-j then c (i.val-j) else 0) := by
        apply sumCong
        intro l hl
        rw [delta l hl]
        have hn : j+l ≠ i.val+128 := by omega
        by_cases eq : l = i.val-j
        · subst l; simp [show j+(i.val-j)=i.val by omega]; grind
        · simp [eq, hn, show j+l ≠ i.val by omega]; grind
      _ = _ := by rw [dot]; simp [row,h,c,show i.val-j<128 by omega]
  · let a := 128+i.val-j
    calc
      _ = total 128 (fun l => if l=a then -(c a) else 0) := by
        apply sumCong
        intro l hl
        rw [delta l hl]
        have hn : j+l ≠ i.val := by omega
        by_cases eq : l = a
        · subst l
          simp [show j+a=i.val+128 by dsimp [a]; omega]; grind
        · simp [eq,hn,show j+l ≠ i.val+128 by dsimp [a] at eq; omega]; grind
      _ = _ := by rw [dot]; simp [row,h,c,a,show 128+i.val-j<128 by omega]

private theorem sumNeg (n : Nat) (f : Nat → F) :
    total n (fun j => -f j) = -total n f := by
  induction n with
  | zero => change (0 : F) = -0; decide
  | succ n ih => simp only [total,ih]; grind

private theorem sumSmall (n : Nat) (g : Nat → Nat) : sumMod n g < q := by
  cases n with
  | zero => exact (by decide : 0 < q)
  | succ n => exact Nat.mod_lt _ (by decide)

private theorem redDifference (a b : Nat) (hb : b ≤ q) :
    red (a+q-b) = red a - red b := by
  have h : red (a+q-b) + red b = red a := by
    rw [←redAdd,Nat.sub_add_cancel (by omega : b ≤ a+q)]
    apply Fin.ext
    exact Nat.add_mod_right _ _
  grind

private theorem productRows (f g : Fin 128 → Nat) (i : Fin 128) :
    red (negacyclicMul f g i) = total 128 (row f g i) := by
  unfold negacyclicMul
  rw [redMod,redDifference _ _ (Nat.le_of_lt (sumSmall _ _)),redSum,redSum]
  have hs := splitSum (i.val+1) (127-i.val) (row f g i)
  rw [show (i.val+1)+(127-i.val)=128 by omega] at hs
  rw [hs]
  let p j := coeff f j * coeff g (i.val-j)
  let m t := let j := i.val+1+t; coeff f j * coeff g (128+i.val-j)
  have pos : total (i.val+1) (row f g i) = total (i.val+1) p := by
    apply sumCong
    intro j hj
    simp [row,show j ≤ i.val by omega,p]
  have neg : total (127-i.val) (fun t => row f g i (i.val+1+t)) =
      -total (127-i.val) m := by
    rw [←sumNeg]
    apply sumCong
    intro t ht
    simp [row,m,show ¬i.val+1+t ≤ i.val by omega]
  rw [pos,neg]
  have ep : ∀ j, j<i.val+1 →
      red (if hj : j<128 then
        if hm : i.val-j<128 then (f ⟨j,hj⟩ * g ⟨i.val-j,hm⟩)%q else 0 else 0) = p j := by
    intro j hj
    simp [p,coeff,show j<128 by omega,show i.val-j<128 by omega,redMod,redMul]
  have em : ∀ t, t<127-i.val →
      (let j := i.val+1+t
       red (if hj : j<128 then if hm : 128+i.val-j<128 then
         (f ⟨j,hj⟩ * g ⟨128+i.val-j,hm⟩)%q else 0 else 0)) = m t := by
    intro t ht
    simp [m,coeff,show i.val+1+t<128 by omega,show 128+i.val-(i.val+1+t)<128 by omega,redMod,redMul]
  rw [sumCong _ _ _ ep, sumCong _ _ _ em]
  grind

end ConvolutionProof

open Autoprize ConvolutionProof in
theorem solution : Autoprize.Statement := by
  intro f g i
  have h : red (spectral f g i) = red (negacyclicMul f g i) := by
    rw [expand,productRows]
    exact sumCong _ _ _ (collapse f g i)
  have result := congrArg Fin.val h
  change spectral f g i % q = negacyclicMul f g i % q at result
  have hl : spectral f g i < q := Nat.mod_lt _ (by decide)
  have hr : negacyclicMul f g i < q := Nat.mod_lt _ (by decide)
  change spectral f g i = negacyclicMul f g i
  simpa only [Nat.mod_eq_of_lt hl, Nat.mod_eq_of_lt hr] using result
