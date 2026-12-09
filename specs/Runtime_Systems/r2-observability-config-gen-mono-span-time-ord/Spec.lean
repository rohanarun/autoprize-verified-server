namespace Autoprize

def PConfigGenMono8Finish (startTs endTs : Nat) : Nat := max startTs endTs

def Statement : Prop :=
  ∀ s e : Nat, s ≤ PConfigGenMono8Finish s e ∧ PConfigGenMono8Finish s e - s + s = PConfigGenMono8Finish s e

end Autoprize
