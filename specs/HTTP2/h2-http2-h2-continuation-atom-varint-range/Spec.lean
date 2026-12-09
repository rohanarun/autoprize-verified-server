namespace Autoprize

def PH2ContinuationAtom9EncodedLen (v : Nat) : Nat :=
  if v < 64 then 1 else if v < 16384 then 2 else if v < 1073741824 then 4 else 8

def Statement : Prop :=
  ∀ a b : Nat, a ≤ b → PH2ContinuationAtom9EncodedLen a ≤ PH2ContinuationAtom9EncodedLen b

end Autoprize
