namespace Autoprize

def PTls13RecLimitExt7NextSeq (s : Nat) : Option Nat :=
  if s + 1 < 4096 then some (s + 1) else none

def Statement : Prop :=
  ∀ s s' : Nat, PTls13RecLimitExt7NextSeq s = some s' → s < s' ∧ s' < 4096

end Autoprize
