namespace Autoprize

structure PTls13EarlySecret4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PTls13EarlySecret4Step (r : PTls13EarlySecret4Ratchet) (nextKey : Nat) : PTls13EarlySecret4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PTls13EarlySecret4Ratchet, ∀ k : Nat,
    (PTls13EarlySecret4Step r k).prevKey = 0 ∧ (PTls13EarlySecret4Step r k).gen = r.gen + 1

end Autoprize
