namespace Autoprize

def PTls13KtlsRxOffload7NextSeq (s : Nat) : Option Nat :=
  if s + 1 < 16384 then some (s + 1) else none

def Statement : Prop :=
  ∀ s s' : Nat, PTls13KtlsRxOffload7NextSeq s = some s' → s < s' ∧ s' < 16384

end Autoprize
