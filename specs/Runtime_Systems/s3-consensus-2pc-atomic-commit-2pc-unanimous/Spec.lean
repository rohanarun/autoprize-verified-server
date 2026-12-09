namespace Autoprize

def P2pcAtomicCommit5Commit (yesCount total : Nat) : Bool := decide (yesCount = total ∧ 0 < total)

def Statement : Prop :=
  ∀ y t : Nat, y < t → P2pcAtomicCommit5Commit y t = false

end Autoprize
