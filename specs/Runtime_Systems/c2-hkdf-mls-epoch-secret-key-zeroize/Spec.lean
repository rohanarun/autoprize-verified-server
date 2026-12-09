namespace Autoprize

structure PMlsEpochSecret4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PMlsEpochSecret4Step (r : PMlsEpochSecret4Ratchet) (nextKey : Nat) : PMlsEpochSecret4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PMlsEpochSecret4Ratchet, ∀ k : Nat,
    (PMlsEpochSecret4Step r k).prevKey = 0 ∧ (PMlsEpochSecret4Step r k).gen = r.gen + 1

end Autoprize
