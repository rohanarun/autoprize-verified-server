namespace Autoprize

def Statement : Prop :=
  ∀ x : Nat, (x / 8192) * 8192 + (x % 8192) = x ∧ x % 8192 < 8192

end Autoprize
