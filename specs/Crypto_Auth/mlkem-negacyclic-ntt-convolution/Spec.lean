namespace Autoprize

def q : Nat := 3329
def zeta : Nat := 17
def invZeta : Nat := 1175
def inv128 : Nat := 3303

def powMod (a : Nat) : Nat -> Nat
  | 0 => 1
  | e + 1 => (a * powMod a e) % q

def sumMod : Nat -> (Nat -> Nat) -> Nat
  | 0, _ => 0
  | n + 1, g => (sumMod n g + g n) % q

def negacyclicNTT (f : Fin 128 -> Nat) (k : Fin 128) : Nat :=
  sumMod 128 (fun j =>
    if h : j < 128 then
      (f ⟨j, h⟩ * powMod zeta ((2 * k.1 + 1) * j)) % q
    else 0)

def negacyclicINTT (F : Fin 128 -> Nat) (i : Fin 128) : Nat :=
  (inv128 * sumMod 128 (fun k =>
    if h : k < 128 then
      (F ⟨k, h⟩ * powMod invZeta ((2 * k + 1) * i.1)) % q
    else 0)) % q

def negacyclicMul (f g : Fin 128 -> Nat) (i : Fin 128) : Nat :=
  let pos := sumMod (i.1 + 1) (fun j =>
    if hj : j < 128 then
      if hm : i.1 - j < 128 then (f ⟨j, hj⟩ * g ⟨i.1 - j, hm⟩) % q else 0
    else 0)
  let neg := sumMod (127 - i.1) (fun t =>
    let j := i.1 + 1 + t
    if hj : j < 128 then
      if hm : 128 + i.1 - j < 128 then (f ⟨j, hj⟩ * g ⟨128 + i.1 - j, hm⟩) % q else 0
    else 0)
  (pos + q - neg) % q

/-- Negacyclic Convolution Theorem over Z_3329[X]/(X^128 + 1) for all polynomials f, g. -/
def Statement : Prop :=
  ∀ (f g : Fin 128 -> Nat) (i : Fin 128),
    negacyclicINTT (fun k => (negacyclicNTT f k * negacyclicNTT g k) % q) i =
    negacyclicMul f g i

end Autoprize
