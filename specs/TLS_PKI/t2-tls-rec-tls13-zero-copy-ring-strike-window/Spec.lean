namespace Autoprize

def PTls13ZeroCopyRing5Fresh (now issued : Nat) : Bool :=
  decide (issued ≤ now ∧ now - issued ≤ 16384)

def Statement : Prop :=
  ∀ now issued : Nat, PTls13ZeroCopyRing5Fresh now issued = true →
    issued ≤ now ∧ now ≤ issued + 16384

end Autoprize
