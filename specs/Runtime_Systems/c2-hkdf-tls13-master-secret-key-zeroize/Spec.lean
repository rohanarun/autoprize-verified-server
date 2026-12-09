namespace Autoprize

structure PTls13MasterSecret4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PTls13MasterSecret4Step (r : PTls13MasterSecret4Ratchet) (nextKey : Nat) : PTls13MasterSecret4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PTls13MasterSecret4Ratchet, ∀ k : Nat,
    (PTls13MasterSecret4Step r k).prevKey = 0 ∧ (PTls13MasterSecret4Step r k).gen = r.gen + 1

end Autoprize
