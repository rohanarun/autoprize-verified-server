namespace Autoprize

def PClassicMceliece3488640Reduce (x : Nat) : Nat := x % 4096

def Statement : Prop :=
  ∀ x y : Nat, PClassicMceliece3488640Reduce (x + y) < 4096 ∧ PClassicMceliece3488640Reduce (x * y) < 4096

end Autoprize
