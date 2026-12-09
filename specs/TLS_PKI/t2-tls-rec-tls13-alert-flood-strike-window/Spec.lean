namespace Autoprize

def PTls13AlertFlood5Fresh (now issued : Nat) : Bool :=
  decide (issued ≤ now ∧ now - issued ≤ 64)

def Statement : Prop :=
  ∀ now issued : Nat, PTls13AlertFlood5Fresh now issued = true →
    issued ≤ now ∧ now ≤ issued + 64

end Autoprize
