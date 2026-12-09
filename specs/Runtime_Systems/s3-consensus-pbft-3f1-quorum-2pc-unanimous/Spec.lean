namespace Autoprize

def PPbft3f1Quorum5Commit (yesCount total : Nat) : Bool := decide (yesCount = total ∧ 0 < total)

def Statement : Prop :=
  ∀ y t : Nat, y < t → PPbft3f1Quorum5Commit y t = false

end Autoprize
