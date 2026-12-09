namespace Autoprize

def PEbpfRegTnumRange7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 4096 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PEbpfRegTnumRange7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 4096

end Autoprize
