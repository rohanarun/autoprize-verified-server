namespace Autoprize

def PTls13EofCloseNotify7NextSeq (s : Nat) : Option Nat :=
  if s + 1 < 1024 then some (s + 1) else none

def Statement : Prop :=
  ∀ s s' : Nat, PTls13EofCloseNotify7NextSeq s = some s' → s < s' ∧ s' < 1024

end Autoprize
