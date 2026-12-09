namespace Autoprize

def PQuicStreamFinSize4Insert (cur entry maxSz : Nat) : Nat :=
  if entry > maxSz then 0
  else if cur + entry ≤ maxSz then cur + entry
  else entry

def Statement : Prop :=
  ∀ cur entry maxSz : Nat, PQuicStreamFinSize4Insert cur entry maxSz ≤ maxSz

end Autoprize
