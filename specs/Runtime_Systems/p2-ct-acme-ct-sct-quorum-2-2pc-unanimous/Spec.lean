namespace Autoprize

def PCtSctQuorum25Commit (yesCount total : Nat) : Bool := decide (yesCount = total ∧ 0 < total)

def Statement : Prop :=
  ∀ y t : Nat, y < t → PCtSctQuorum25Commit y t = false

end Autoprize
