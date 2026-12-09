namespace Autoprize

structure PHpkeKeySchedule4Ratchet where
  gen : Nat
  curKey : Nat
  prevKey : Nat

def PHpkeKeySchedule4Step (r : PHpkeKeySchedule4Ratchet) (nextKey : Nat) : PHpkeKeySchedule4Ratchet :=
  { gen := r.gen + 1, curKey := nextKey, prevKey := 0 }

def Statement : Prop :=
  ∀ r : PHpkeKeySchedule4Ratchet, ∀ k : Nat,
    (PHpkeKeySchedule4Step r k).prevKey = 0 ∧ (PHpkeKeySchedule4Step r k).gen = r.gen + 1

end Autoprize
