namespace Autoprize

def PNtruHrss7011AddMod (a b : Nat) : Nat := (a + b) % 8192

def Statement : Prop :=
  ∀ a b : Nat, PNtruHrss7011AddMod (a % 8192) (b % 8192) = PNtruHrss7011AddMod a b

end Autoprize
