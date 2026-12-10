namespace Autoprize

def PZ1ClosureFullMsgEos8UpgradeOk (oldG newG avail minA : Nat) : Bool :=
  decide (oldG ≤ newG ∧ minA ≤ avail)

def Statement : Prop :=
  ∀ og ng a m : Nat, PZ1ClosureFullMsgEos8UpgradeOk og ng a m = true → og ≤ ng ∧ m ≤ a

end Autoprize
