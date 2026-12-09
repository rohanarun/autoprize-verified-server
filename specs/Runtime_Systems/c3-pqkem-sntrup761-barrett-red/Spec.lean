namespace Autoprize

def Statement : Prop :=
  ∀ x : Nat, (x / 4591) * 4591 + (x % 4591) = x ∧ x % 4591 < 4591

end Autoprize
