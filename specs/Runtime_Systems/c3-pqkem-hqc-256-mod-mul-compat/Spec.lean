namespace Autoprize

def PHqc2562MulMod (a b : Nat) : Nat := (a * b) % 257

def Statement : Prop :=
  ∀ a b : Nat, PHqc2562MulMod (a % 257) (b % 257) = PHqc2562MulMod a b

end Autoprize
