namespace Autoprize

def PK2VmmFsFsFlockExcl6IsStackValid (off : Nat) : Bool := decide (256 ≤ off)

def Statement : Prop :=
  ∀ off : Nat, off < 256 → PK2VmmFsFsFlockExcl6IsStackValid off = false

end Autoprize
