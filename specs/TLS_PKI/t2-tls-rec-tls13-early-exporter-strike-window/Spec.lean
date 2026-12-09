namespace Autoprize

def PTls13EarlyExporter5Fresh (now issued : Nat) : Bool :=
  decide (issued ≤ now ∧ now - issued ≤ 1024)

def Statement : Prop :=
  ∀ now issued : Nat, PTls13EarlyExporter5Fresh now issued = true →
    issued ≤ now ∧ now ≤ issued + 1024

end Autoprize
