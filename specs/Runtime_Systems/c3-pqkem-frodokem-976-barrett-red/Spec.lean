namespace Autoprize

def Statement : Prop :=
  ∀ x : Nat, (x / 65536) * 65536 + (x % 65536) = x ∧ x % 65536 < 65536

end Autoprize
