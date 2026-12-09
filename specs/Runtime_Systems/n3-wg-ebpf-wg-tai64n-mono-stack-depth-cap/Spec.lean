namespace Autoprize

def PWgTai64nMono7AllocFrame (used frame : Nat) : Option Nat :=
  if used + frame ≤ 12 then some (used + frame) else none

def Statement : Prop :=
  ∀ u f u' : Nat, PWgTai64nMono7AllocFrame u f = some u' → u ≤ u' ∧ u' ≤ 12

end Autoprize
