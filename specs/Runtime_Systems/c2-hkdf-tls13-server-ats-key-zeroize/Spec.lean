namespace Autoprize

structure PTls13ServerAts4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PTls13ServerAts4Step (r : PTls13ServerAts4Ratchet) (nextKey : Nat) : PTls13ServerAts4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PTls13ServerAts4Ratchet, ∀ k : Nat,
    (PTls13ServerAts4Step r k).prevKey = 0 ∧ (PTls13ServerAts4Step r k).gen = r.gen + 1

end Autoprize
