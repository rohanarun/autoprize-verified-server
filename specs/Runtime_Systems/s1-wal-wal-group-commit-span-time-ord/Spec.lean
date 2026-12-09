namespace Autoprize

def PWalGroupCommit8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalGroupCommit8Finish s e ∧ PWalGroupCommit8Finish s e - s + s = PWalGroupCommit8Finish s e

end Autoprize
