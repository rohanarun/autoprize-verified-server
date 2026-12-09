namespace Autoprize

def Statement : Prop :=
  ∀ x : Nat, (x / 32768) * 32768 + (x % 32768) = x ∧ x % 32768 < 32768

end Autoprize
