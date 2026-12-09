namespace Autoprize

structure PNoiseCkSplit4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PNoiseCkSplit4Step (r : PNoiseCkSplit4Ratchet) (nextKey : Nat) : PNoiseCkSplit4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PNoiseCkSplit4Ratchet, ∀ k : Nat,
    (PNoiseCkSplit4Step r k).prevKey = 0 ∧ (PNoiseCkSplit4Step r k).gen = r.gen + 1

end Autoprize
