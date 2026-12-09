namespace Autoprize

def PTls130rttStrike5Fresh (now issued : Nat) : Bool :=
  decide (issued ≤ now ∧ now - issued ≤ 4096)

def Statement : Prop :=
  ∀ now issued : Nat, PTls130rttStrike5Fresh now issued = true →
    issued ≤ now ∧ now ≤ issued + 4096

end Autoprize
