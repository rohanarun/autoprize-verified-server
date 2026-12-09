namespace Autoprize

def PTls13MaxFragLen5Fresh (now issued : Nat) : Bool :=
  decide (issued ≤ now ∧ now - issued ≤ 2048)

def Statement : Prop :=
  ∀ now issued : Nat, PTls13MaxFragLen5Fresh now issued = true →
    issued ≤ now ∧ now ≤ issued + 2048

end Autoprize
