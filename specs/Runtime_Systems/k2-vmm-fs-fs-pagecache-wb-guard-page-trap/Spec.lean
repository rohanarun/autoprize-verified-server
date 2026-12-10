namespace Autoprize

def PK2VmmFsFsPagecacheWb6IsStackValid (off : Nat) : Bool := decide (4096 ≤ off)

def Statement : Prop :=
  ∀ off : Nat, off < 4096 → PK2VmmFsFsPagecacheWb6IsStackValid off = false

end Autoprize
