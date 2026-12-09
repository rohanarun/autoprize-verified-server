namespace Autoprize

def PQuicLossThresh39EncodedLen (v : Nat) : Nat :=
  if v < 64 then 1 else if v < 16384 then 2 else if v < 1073741824 then 4 else 8

def Statement : Prop :=
  ∀ a b : Nat, a ≤ b → PQuicLossThresh39EncodedLen a ≤ PQuicLossThresh39EncodedLen b

end Autoprize
