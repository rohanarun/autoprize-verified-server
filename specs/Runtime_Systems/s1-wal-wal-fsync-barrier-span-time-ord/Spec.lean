namespace Autoprize

def PWalFsyncBarrier8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalFsyncBarrier8Finish s e ∧ PWalFsyncBarrier8Finish s e - s + s = PWalFsyncBarrier8Finish s e

end Autoprize
