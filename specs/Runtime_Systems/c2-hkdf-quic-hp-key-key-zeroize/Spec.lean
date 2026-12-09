namespace Autoprize

structure PQuicHpKey4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PQuicHpKey4Step (r : PQuicHpKey4Ratchet) (nextKey : Nat) : PQuicHpKey4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PQuicHpKey4Ratchet, ∀ k : Nat,
    (PQuicHpKey4Step r k).prevKey = 0 ∧ (PQuicHpKey4Step r k).gen = r.gen + 1

end Autoprize
