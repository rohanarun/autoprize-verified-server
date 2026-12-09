namespace Autoprize

def PWalCrc32cFrame8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PWalCrc32cFrame8Finish s e ∧ PWalCrc32cFrame8Finish s e - s + s = PWalCrc32cFrame8Finish s e

end Autoprize
