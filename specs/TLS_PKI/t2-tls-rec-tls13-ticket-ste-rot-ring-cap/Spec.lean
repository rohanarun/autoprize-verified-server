namespace Autoprize

def PTls13TicketSteRot4Enqueue (used add : Nat) : Nat :=
  if used + add ≤ 3600 then used + add else used

def Statement : Prop :=
  ∀ used add : Nat, used ≤ 3600 →
    PTls13TicketSteRot4Enqueue used add ≤ 3600 ∧ used ≤ PTls13TicketSteRot4Enqueue used add

end Autoprize
