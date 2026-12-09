namespace Autoprize

def PPaxosQuorumInter5Commit (yesCount total : Nat) : Bool := decide (yesCount = total ∧ 0 < total)

def Statement : Prop :=
  ∀ y t : Nat, y < t → PPaxosQuorumInter5Commit y t = false

end Autoprize
