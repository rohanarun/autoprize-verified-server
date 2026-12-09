namespace Autoprize

def PTls13MaxFragLen7NextSeq (s : Nat) : Option Nat :=
  if s + 1 < 2048 then some (s + 1) else none

def Statement : Prop :=
  ∀ s s' : Nat, PTls13MaxFragLen7NextSeq s = some s' → s < s' ∧ s' < 2048

end Autoprize
