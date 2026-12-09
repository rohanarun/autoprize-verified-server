namespace Autoprize

def PTls13TicketSteRot6AcceptEarly (used chunk : Nat) : Nat :=
  if used + chunk ≤ 3600 then used + chunk else used

def PTls13TicketSteRot6FoldEarly (used : Nat) (chunks : List Nat) : Nat :=
  chunks.foldl PTls13TicketSteRot6AcceptEarly used

def Statement : Prop :=
  ∀ chunks : List Nat, ∀ used : Nat, used ≤ 3600 →
    PTls13TicketSteRot6FoldEarly used chunks ≤ 3600

end Autoprize
