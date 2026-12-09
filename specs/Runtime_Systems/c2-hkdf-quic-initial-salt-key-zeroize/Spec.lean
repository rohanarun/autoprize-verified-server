namespace Autoprize

structure PQuicInitialSalt4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PQuicInitialSalt4Step (r : PQuicInitialSalt4Ratchet) (nextKey : Nat) : PQuicInitialSalt4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PQuicInitialSalt4Ratchet, ∀ k : Nat,
    (PQuicInitialSalt4Step r k).prevKey = 0 ∧ (PQuicInitialSalt4Step r k).gen = r.gen + 1

end Autoprize
