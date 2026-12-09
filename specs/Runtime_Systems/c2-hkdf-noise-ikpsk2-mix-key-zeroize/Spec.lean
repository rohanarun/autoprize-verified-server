namespace Autoprize

structure PNoiseIkpsk2Mix4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PNoiseIkpsk2Mix4Step (r : PNoiseIkpsk2Mix4Ratchet) (nextKey : Nat) : PNoiseIkpsk2Mix4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PNoiseIkpsk2Mix4Ratchet, ∀ k : Nat,
    (PNoiseIkpsk2Mix4Step r k).prevKey = 0 ∧ (PNoiseIkpsk2Mix4Step r k).gen = r.gen + 1

end Autoprize
