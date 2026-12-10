namespace Autoprize

def PK2VmmFsFsInodeNlink6IsStackValid (off : Nat) : Bool := decide (1024 ≤ off)

def Statement : Prop :=
  ∀ off : Nat, off < 1024 → PK2VmmFsFsInodeNlink6IsStackValid off = false

end Autoprize
