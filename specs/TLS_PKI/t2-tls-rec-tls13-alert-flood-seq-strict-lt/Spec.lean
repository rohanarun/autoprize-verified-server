namespace Autoprize

def PTls13AlertFlood7NextSeq (s : Nat) : Option Nat :=
  if s + 1 < 64 then some (s + 1) else none

def Statement : Prop :=
  ∀ s s' : Nat, PTls13AlertFlood7NextSeq s = some s' → s < s' ∧ s' < 64

end Autoprize
