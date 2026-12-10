namespace Autoprize

def PK2VmmFsFsQuotaBlocks6IsStackValid (off : Nat) : Bool := decide (65536 ≤ off)

def Statement : Prop :=
  ∀ off : Nat, off < 65536 → PK2VmmFsFsQuotaBlocks6IsStackValid off = false

end Autoprize
