namespace Autoprize

def PRaftElectionSafe5Commit (yesCount total : Nat) : Bool := decide (yesCount = total ∧ 0 < total)

def Statement : Prop :=
  ∀ y t : Nat, y < t → PRaftElectionSafe5Commit y t = false

end Autoprize
