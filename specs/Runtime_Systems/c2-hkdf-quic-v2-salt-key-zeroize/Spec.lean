namespace Autoprize

structure PQuicV2Salt4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PQuicV2Salt4Step (r : PQuicV2Salt4Ratchet) (nextKey : Nat) : PQuicV2Salt4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PQuicV2Salt4Ratchet, ∀ k : Nat,
    (PQuicV2Salt4Step r k).prevKey = 0 ∧ (PQuicV2Salt4Step r k).gen = r.gen + 1

end Autoprize
