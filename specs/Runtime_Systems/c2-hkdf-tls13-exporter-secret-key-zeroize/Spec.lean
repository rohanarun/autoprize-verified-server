namespace Autoprize

structure PTls13ExporterSecret4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PTls13ExporterSecret4Step (r : PTls13ExporterSecret4Ratchet) (nextKey : Nat) : PTls13ExporterSecret4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PTls13ExporterSecret4Ratchet, ∀ k : Nat,
    (PTls13ExporterSecret4Step r k).prevKey = 0 ∧ (PTls13ExporterSecret4Step r k).gen = r.gen + 1

end Autoprize
