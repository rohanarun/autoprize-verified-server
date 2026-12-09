namespace Autoprize

def PNtruHrss7012MulMod (a b : Nat) : Nat := (a * b) % 8192

def Statement : Prop :=
  ∀ a b : Nat, PNtruHrss7012MulMod (a % 8192) (b % 8192) = PNtruHrss7012MulMod a b

end Autoprize
