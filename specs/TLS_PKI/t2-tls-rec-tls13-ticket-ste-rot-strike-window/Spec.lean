namespace Autoprize

def PTls13TicketSteRot5Fresh (now issued : Nat) : Bool :=
  decide (issued ≤ now ∧ now - issued ≤ 3600)

def Statement : Prop :=
  ∀ now issued : Nat, PTls13TicketSteRot5Fresh now issued = true →
    issued ≤ now ∧ now ≤ issued + 3600

end Autoprize
