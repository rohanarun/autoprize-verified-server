namespace Autoprize

def PTls13RecSeqno7NextSeq (s : Nat) : Option Nat :=
  if s + 1 < 65536 then some (s + 1) else none

def Statement : Prop :=
  ∀ s s' : Nat, PTls13RecSeqno7NextSeq s = some s' → s < s' ∧ s' < 65536

end Autoprize
