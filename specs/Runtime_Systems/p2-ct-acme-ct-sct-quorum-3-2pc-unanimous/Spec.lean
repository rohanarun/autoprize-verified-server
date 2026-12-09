namespace Autoprize

def PCtSctQuorum35Commit (yesCount total : Nat) : Bool := decide (yesCount = total ∧ 0 < total)

def Statement : Prop :=
  ∀ y t : Nat, y < t → PCtSctQuorum35Commit y t = false

end Autoprize
