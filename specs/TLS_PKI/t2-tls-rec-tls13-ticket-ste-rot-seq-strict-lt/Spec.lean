namespace Autoprize

def PTls13TicketSteRot7NextSeq (s : Nat) : Option Nat :=
  if s + 1 < 3600 then some (s + 1) else none

def Statement : Prop :=
  ∀ s s' : Nat, PTls13TicketSteRot7NextSeq s = some s' → s < s' ∧ s' < 3600

end Autoprize
