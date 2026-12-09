namespace Autoprize

structure PTls13ClientHts4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PTls13ClientHts4Step (r : PTls13ClientHts4Ratchet) (nextKey : Nat) : PTls13ClientHts4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PTls13ClientHts4Ratchet, ∀ k : Nat,
    (PTls13ClientHts4Step r k).prevKey = 0 ∧ (PTls13ClientHts4Step r k).gen = r.gen + 1

end Autoprize
