namespace Autoprize

def PClassicMceliece3488641AddMod (a b : Nat) : Nat := (a + b) % 4096

def Statement : Prop :=
  ∀ a b : Nat, PClassicMceliece3488641AddMod (a % 4096) (b % 4096) = PClassicMceliece3488641AddMod a b

end Autoprize
