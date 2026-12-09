namespace Autoprize

def PSecp256r1Mlkem7680Reduce (x : Nat) : Nat := x % 3329

def Statement : Prop :=
  ∀ x y : Nat, PSecp256r1Mlkem7680Reduce (x + y) < 3329 ∧ PSecp256r1Mlkem7680Reduce (x * y) < 3329

end Autoprize
