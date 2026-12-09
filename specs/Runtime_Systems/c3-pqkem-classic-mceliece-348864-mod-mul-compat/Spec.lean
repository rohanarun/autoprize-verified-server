namespace Autoprize

def PClassicMceliece3488642MulMod (a b : Nat) : Nat := (a * b) % 4096

def Statement : Prop :=
  ∀ a b : Nat, PClassicMceliece3488642MulMod (a % 4096) (b % 4096) = PClassicMceliece3488642MulMod a b

end Autoprize
