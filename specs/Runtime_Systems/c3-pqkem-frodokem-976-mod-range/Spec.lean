namespace Autoprize

def PFrodokem9760Reduce (x : Nat) : Nat := x % 65536

def Statement : Prop :=
  ∀ x y : Nat, PFrodokem9760Reduce (x + y) < 65536 ∧ PFrodokem9760Reduce (x * y) < 65536

end Autoprize
