namespace Autoprize

def PTls130rttBloom7NextSeq (s : Nat) : Option Nat :=
  if s + 1 < 8192 then some (s + 1) else none

def Statement : Prop :=
  ∀ s s' : Nat, PTls130rttBloom7NextSeq s = some s' → s < s' ∧ s' < 8192

end Autoprize
