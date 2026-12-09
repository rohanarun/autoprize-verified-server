namespace Autoprize

def PX25519Mlkem7680Reduce (x : Nat) : Nat := x % 3329

def Statement : Prop :=
  ∀ x y : Nat, PX25519Mlkem7680Reduce (x + y) < 3329 ∧ PX25519Mlkem7680Reduce (x * y) < 3329

end Autoprize
