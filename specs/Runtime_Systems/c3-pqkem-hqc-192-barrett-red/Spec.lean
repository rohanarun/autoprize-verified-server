namespace Autoprize

def Statement : Prop :=
  ∀ x : Nat, (x / 257) * 257 + (x % 257) = x ∧ x % 257 < 257

end Autoprize
