namespace Autoprize

def PTls130rttBloom5Fresh (now issued : Nat) : Bool :=
  decide (issued ≤ now ∧ now - issued ≤ 8192)

def Statement : Prop :=
  ∀ now issued : Nat, PTls130rttBloom5Fresh now issued = true →
    issued ≤ now ∧ now ≤ issued + 8192

end Autoprize
