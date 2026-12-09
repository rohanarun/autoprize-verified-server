namespace Autoprize

def POcspResponderEku5Commit (yesCount total : Nat) : Bool := decide (yesCount = total ∧ 0 < total)

def Statement : Prop :=
  ∀ y t : Nat, y < t → POcspResponderEku5Commit y t = false

end Autoprize
