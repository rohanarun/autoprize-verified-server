namespace Autoprize

def PK2VmmFsFsSymlinkDepth6IsStackValid (off : Nat) : Bool := decide (40 ≤ off)

def Statement : Prop :=
  ∀ off : Nat, off < 40 → PK2VmmFsFsSymlinkDepth6IsStackValid off = false

end Autoprize
