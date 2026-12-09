namespace Autoprize

def PCtSthMonotonic5Commit (yesCount total : Nat) : Bool := decide (yesCount = total ∧ 0 < total)

def Statement : Prop :=
  ∀ y t : Nat, y < t → PCtSthMonotonic5Commit y t = false

end Autoprize
