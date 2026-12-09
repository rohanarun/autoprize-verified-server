namespace Autoprize

def PEbpfStack512b7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 512 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PEbpfStack512b7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 512

end Autoprize
