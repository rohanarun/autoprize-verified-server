namespace Autoprize

structure PJwtCekDerive4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PJwtCekDerive4Step (r : PJwtCekDerive4Ratchet) (nextKey : Nat) : PJwtCekDerive4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PJwtCekDerive4Ratchet, ∀ k : Nat,
    (PJwtCekDerive4Step r k).prevKey = 0 ∧ (PJwtCekDerive4Step r k).gen = r.gen + 1

end Autoprize
