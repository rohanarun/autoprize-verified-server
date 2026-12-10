namespace Autoprize

def PK2VmmFsVmmGuardPage6IsStackValid (off : Nat) : Bool := decide (4096 ≤ off)

def Statement : Prop :=
  ∀ off : Nat, off < 4096 → PK2VmmFsVmmGuardPage6IsStackValid off = false

end Autoprize
