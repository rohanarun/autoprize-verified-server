namespace Autoprize

def PWalNvmeAtomic8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalNvmeAtomic8Finish s e ∧ PWalNvmeAtomic8Finish s e - s + s = PWalNvmeAtomic8Finish s e

end Autoprize
