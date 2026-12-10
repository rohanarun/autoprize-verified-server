namespace Autoprize

def PK2VmmFsVmmHugepageAln6IsStackValid (off : Nat) : Bool := decide (2097152 ≤ off)

def Statement : Prop :=
  ∀ off : Nat, off < 2097152 → PK2VmmFsVmmHugepageAln6IsStackValid off = false

end Autoprize
