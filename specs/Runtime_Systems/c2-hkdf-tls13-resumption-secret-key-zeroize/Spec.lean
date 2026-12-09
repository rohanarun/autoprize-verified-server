namespace Autoprize

structure PTls13ResumptionSecret4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PTls13ResumptionSecret4Step (r : PTls13ResumptionSecret4Ratchet) (nextKey : Nat) : PTls13ResumptionSecret4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PTls13ResumptionSecret4Ratchet, ∀ k : Nat,
    (PTls13ResumptionSecret4Step r k).prevKey = 0 ∧ (PTls13ResumptionSecret4Step r k).gen = r.gen + 1

end Autoprize
