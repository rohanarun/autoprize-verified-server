namespace Autoprize

def PTls13RekeyAeadLim7NextSeq (s : Nat) : Option Nat :=
  if s + 1 < 32768 then some (s + 1) else none

def Statement : Prop :=
  ∀ s s' : Nat, PTls13RekeyAeadLim7NextSeq s = some s' → s < s' ∧ s' < 32768

end Autoprize
