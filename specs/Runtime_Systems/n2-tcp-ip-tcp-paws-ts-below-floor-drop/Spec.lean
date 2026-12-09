namespace Autoprize

def PTcpPawsTs0InWindow (highest seq : Nat) : Bool :=
  decide (seq + 1024 ≥ highest ∧ seq ≤ highest)

def Statement : Prop :=
  ∀ h s : Nat, s + 1024 < h → PTcpPawsTs0InWindow h s = false

end Autoprize
