namespace Autoprize

def PX25519Sntrup7610Reduce (x : Nat) : Nat := x % 4591

def Statement : Prop :=
  ∀ x y : Nat, PX25519Sntrup7610Reduce (x + y) < 4591 ∧ PX25519Sntrup7610Reduce (x * y) < 4591

end Autoprize
