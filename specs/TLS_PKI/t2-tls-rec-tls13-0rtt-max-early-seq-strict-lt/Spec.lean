namespace Autoprize

def PTls130rttMaxEarly7NextSeq (s : Nat) : Option Nat :=
  if s + 1 < 16384 then some (s + 1) else none

def Statement : Prop :=
  ∀ s s' : Nat, PTls130rttMaxEarly7NextSeq s = some s' → s < s' ∧ s' < 16384

end Autoprize
