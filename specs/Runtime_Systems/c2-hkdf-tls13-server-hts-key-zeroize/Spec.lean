namespace Autoprize

structure PTls13ServerHts4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PTls13ServerHts4Step (r : PTls13ServerHts4Ratchet) (nextKey : Nat) : PTls13ServerHts4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PTls13ServerHts4Ratchet, ∀ k : Nat,
    (PTls13ServerHts4Step r k).prevKey = 0 ∧ (PTls13ServerHts4Step r k).gen = r.gen + 1

end Autoprize
