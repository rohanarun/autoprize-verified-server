namespace Autoprize

def PTls13RecSeqno5Fresh (now issued : Nat) : Bool :=
  decide (issued ≤ now ∧ now - issued ≤ 65536)

def Statement : Prop :=
  ∀ now issued : Nat, PTls13RecSeqno5Fresh now issued = true →
    issued ≤ now ∧ now ≤ issued + 65536

end Autoprize
