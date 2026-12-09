namespace Autoprize

def PCaaCriticalFlag5Commit (yesCount total : Nat) : Bool := decide (yesCount = total ∧ 0 < total)

def Statement : Prop :=
  ∀ y t : Nat, y < t → PCaaCriticalFlag5Commit y t = false

end Autoprize
