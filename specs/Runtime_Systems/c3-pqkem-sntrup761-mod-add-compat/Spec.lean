namespace Autoprize

def PSntrup7611AddMod (a b : Nat) : Nat := (a + b) % 4591

def Statement : Prop :=
  ∀ a b : Nat, PSntrup7611AddMod (a % 4591) (b % 4591) = PSntrup7611AddMod a b

end Autoprize
