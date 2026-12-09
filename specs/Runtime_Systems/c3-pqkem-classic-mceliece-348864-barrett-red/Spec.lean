namespace Autoprize

def Statement : Prop :=
  ∀ x : Nat, (x / 4096) * 4096 + (x % 4096) = x ∧ x % 4096 < 4096

end Autoprize
