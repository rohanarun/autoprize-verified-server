namespace Autoprize

def PQuicStatelessReset4Insert (cur entry maxSz : Nat) : Nat :=
  if entry > maxSz then 0
  else if cur + entry ≤ maxSz then cur + entry
  else entry

def Statement : Prop :=
  ∀ cur entry maxSz : Nat, PQuicStatelessReset4Insert cur entry maxSz ≤ maxSz

end Autoprize
