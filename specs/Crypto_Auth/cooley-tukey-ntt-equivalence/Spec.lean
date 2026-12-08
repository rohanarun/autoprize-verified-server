namespace Autoprize

/-- ML-KEM modulus q = 3329. -/
def q : Nat := 3329

/-- Primitive 128th root of unity mod 3329: 17^2 = 289 (289^64 ≡ -1 mod 3329). -/
def omega : Nat := 289

def powMod (a : Nat) : Nat -> Nat
  | 0 => 1
  | e + 1 => (a * powMod a e) % q

def sumMod : Nat -> (Nat -> Nat) -> Nat
  | 0, _ => 0
  | n + 1, g => (sumMod n g + g n) % q

/-- Naive O(n^2) DFT over Z/3329Z. -/
def naiveDFT (n w : Nat) (f : Nat -> Nat) (k : Nat) : Nat :=
  sumMod n (fun j => (f j * powMod w (j * k)) % q)

/-- Radix-2 Cooley-Tukey O(n log n) butterfly NTT of size 2^m over Z/3329Z. -/
def ctNTT : Nat -> Nat -> (Nat -> Nat) -> Nat -> Nat
  | 0, _, f, _ => f 0 % q
  | m + 1, w, f, k =>
      let half := 2 ^ m
      let w2 := (w * w) % q
      let ev := fun j => f (2 * j)
      let od := fun j => f (2 * j + 1)
      if k < half then
        let e := ctNTT m w2 ev k
        let o := ctNTT m w2 od k
        (e + (powMod w k * o) % q) % q
      else
        let r := k - half
        let e := ctNTT m w2 ev r
        let o := ctNTT m w2 od r
        let t := (powMod w r * o) % q
        (e + q - t) % q

/-- Functional equivalence of radix-2 Cooley-Tukey NTT and naive DFT for all inputs f. -/
def Statement : Prop :=
  ∀ (f : Nat -> Nat) (k : Nat), k < 128 ->
    ctNTT 7 omega f k = naiveDFT 128 omega f k

end Autoprize
