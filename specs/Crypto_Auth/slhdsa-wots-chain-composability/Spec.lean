namespace Autoprize

/-- Position-tweaked WOTS+ hash chain: applies F starting at index `start` for `steps` iterations. -/
def chain (F : Nat -> Nat -> Nat) (x : Nat) (start : Nat) : Nat -> Nat
  | 0 => x
  | steps + 1 => F (start + steps) (chain F x start steps)

/-- WOTS+ public key for one chain: chain sk 0 (w - 1). -/
def wotsPk (F : Nat -> Nat -> Nat) (w sk : Nat) : Nat :=
  chain F sk 0 (w - 1)

/-- WOTS+ signature for digit d < w: chain sk 0 d. -/
def wotsSign (F : Nat -> Nat -> Nat) (sk d : Nat) : Nat :=
  chain F sk 0 d

/-- WOTS+ verification computes candidate public key from signature and digit d: chain sig d (w - 1 - d). -/
def wotsVerify (F : Nat -> Nat -> Nat) (w sig d : Nat) : Nat :=
  chain F sig d (w - 1 - d)

/-- FIPS 205 WOTS+ Hash-Chain Composability & Exact Public-Key Recovery. -/
def Statement : Prop :=
  (∀ (F : Nat -> Nat -> Nat) (x start a b : Nat),
    chain F (chain F x start a) (start + a) b = chain F x start (a + b)) ∧
  (∀ (F : Nat -> Nat -> Nat) (w sk d : Nat),
    w ≥ 2 -> d < w ->
    wotsVerify F w (wotsSign F sk d) d = wotsPk F w sk)

end Autoprize
