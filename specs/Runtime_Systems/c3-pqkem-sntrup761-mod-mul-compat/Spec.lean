namespace Autoprize

def PSntrup7612MulMod (a b : Nat) : Nat := (a * b) % 4591

def Statement : Prop :=
  ∀ a b : Nat, PSntrup7612MulMod (a % 4591) (b % 4591) = PSntrup7612MulMod a b

end Autoprize
