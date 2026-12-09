namespace Autoprize

def PSecp384r1Mlkem10240Reduce (x : Nat) : Nat := x % 3329

def Statement : Prop :=
  ∀ x y : Nat, PSecp384r1Mlkem10240Reduce (x + y) < 3329 ∧ PSecp384r1Mlkem10240Reduce (x * y) < 3329

end Autoprize
