namespace Autoprize

def PTls13RekeyAeadLim5Fresh (now issued : Nat) : Bool :=
  decide (issued ≤ now ∧ now - issued ≤ 32768)

def Statement : Prop :=
  ∀ now issued : Nat, PTls13RekeyAeadLim5Fresh now issued = true →
    issued ≤ now ∧ now ≤ issued + 32768

end Autoprize
