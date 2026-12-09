namespace Autoprize

def PNtruHps20485090Reduce (x : Nat) : Nat := x % 2048

def Statement : Prop :=
  ∀ x y : Nat, PNtruHps20485090Reduce (x + y) < 2048 ∧ PNtruHps20485090Reduce (x * y) < 2048

end Autoprize
