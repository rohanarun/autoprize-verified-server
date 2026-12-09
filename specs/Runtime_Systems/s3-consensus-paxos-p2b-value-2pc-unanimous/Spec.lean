namespace Autoprize

def PPaxosP2bValue5Commit (yesCount total : Nat) : Bool := decide (yesCount = total ∧ 0 < total)

def Statement : Prop :=
  ∀ y t : Nat, y < t → PPaxosP2bValue5Commit y t = false

end Autoprize
