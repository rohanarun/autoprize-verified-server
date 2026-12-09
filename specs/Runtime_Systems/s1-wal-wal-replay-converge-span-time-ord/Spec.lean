namespace Autoprize

def PWalReplayConverge8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalReplayConverge8Finish s e ∧ PWalReplayConverge8Finish s e - s + s = PWalReplayConverge8Finish s e

end Autoprize
