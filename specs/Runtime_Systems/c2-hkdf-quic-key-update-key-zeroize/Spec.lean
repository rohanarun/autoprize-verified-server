namespace Autoprize

structure PQuicKeyUpdate4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PQuicKeyUpdate4Step (r : PQuicKeyUpdate4Ratchet) (nextKey : Nat) : PQuicKeyUpdate4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PQuicKeyUpdate4Ratchet, ∀ k : Nat,
    (PQuicKeyUpdate4Step r k).prevKey = 0 ∧ (PQuicKeyUpdate4Step r k).gen = r.gen + 1

end Autoprize
