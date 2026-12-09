namespace Autoprize

def PXdpSynproxyChk7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 1500 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PXdpSynproxyChk7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 1500

end Autoprize
