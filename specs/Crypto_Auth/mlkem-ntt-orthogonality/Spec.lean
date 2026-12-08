namespace Autoprize

/-- ML-KEM modulus q = 3329 (FIPS 203). -/
def q : Nat := 3329

/-- Primitive 128th root of unity modulo 3329: omega = 17^2 = 289. -/
def omega : Nat := 289

/-- Multiplicative inverse of omega = 289 modulo 3329. -/
def invOmega : Nat := 2419

/-- Multiplicative inverse of 128 modulo 3329. -/
def inv128 : Nat := 3303

/-- Modular exponentiation a^e mod q. -/
def powMod (a : Nat) : Nat -> Nat
  | 0 => 1
  | e + 1 => (a * powMod a e) % q

/-- Sum of g(0) + g(1) + ... + g(n-1) modulo q. -/
def sumMod : Nat -> (Nat -> Nat) -> Nat
  | 0, _ => 0
  | n + 1, g => (sumMod n g + g n) % q

/-- 128-point forward NTT over Z/3329Z. -/
def ntt (f : Fin 128 -> Nat) (k : Fin 128) : Nat :=
  sumMod 128 (fun j =>
    if h : j < 128 then
      (f ⟨j, h⟩ * powMod omega (j * k.1)) % q
    else 0)

/-- 128-point inverse NTT over Z/3329Z. -/
def intt (F : Fin 128 -> Nat) (i : Fin 128) : Nat :=
  (inv128 * sumMod 128 (fun k =>
    if h : k < 128 then
      (F ⟨k, h⟩ * powMod invOmega (i.1 * k)) % q
    else 0)) % q

/-- Full NTT/INTT round-trip inversion for all coefficient vectors f. -/
def Statement : Prop :=
  ∀ (f : Fin 128 -> Nat) (i : Fin 128),
    intt (ntt f) i = (f i) % q

end Autoprize
