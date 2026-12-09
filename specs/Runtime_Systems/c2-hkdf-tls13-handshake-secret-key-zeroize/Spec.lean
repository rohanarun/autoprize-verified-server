namespace Autoprize

structure PTls13HandshakeSecret4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PTls13HandshakeSecret4Step (r : PTls13HandshakeSecret4Ratchet) (nextKey : Nat) : PTls13HandshakeSecret4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PTls13HandshakeSecret4Ratchet, ∀ k : Nat,
    (PTls13HandshakeSecret4Step r k).prevKey = 0 ∧ (PTls13HandshakeSecret4Step r k).gen = r.gen + 1

end Autoprize
