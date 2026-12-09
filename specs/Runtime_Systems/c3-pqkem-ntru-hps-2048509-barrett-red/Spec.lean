namespace Autoprize

def Statement : Prop :=
  ∀ x : Nat, (x / 2048) * 2048 + (x % 2048) = x ∧ x % 2048 < 2048

end Autoprize
