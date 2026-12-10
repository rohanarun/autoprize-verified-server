namespace Autoprize

def PK2VmmFsFsFdRefcnt6IsStackValid (off : Nat) : Bool := decide (1024 ≤ off)

def Statement : Prop :=
  ∀ off : Nat, off < 1024 → PK2VmmFsFsFdRefcnt6IsStackValid off = false

end Autoprize
