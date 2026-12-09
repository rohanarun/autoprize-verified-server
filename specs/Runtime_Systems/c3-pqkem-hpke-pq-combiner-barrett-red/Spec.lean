namespace Autoprize

def Statement : Prop :=
  ∀ x : Nat, (x / 3329) * 3329 + (x % 3329) = x ∧ x % 3329 < 3329

end Autoprize
