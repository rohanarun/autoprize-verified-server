namespace Autoprize

def PTls13RecLimitExt5Fresh (now issued : Nat) : Bool :=
  decide (issued ≤ now ∧ now - issued ≤ 4096)

def Statement : Prop :=
  ∀ now issued : Nat, PTls13RecLimitExt5Fresh now issued = true →
    issued ≤ now ∧ now ≤ issued + 4096

end Autoprize
