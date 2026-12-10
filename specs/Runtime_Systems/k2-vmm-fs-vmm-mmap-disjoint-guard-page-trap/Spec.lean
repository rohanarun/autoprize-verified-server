namespace Autoprize

def PK2VmmFsVmmMmapDisjoint6IsStackValid (off : Nat) : Bool := decide (4096 ≤ off)

def Statement : Prop :=
  ∀ off : Nat, off < 4096 → PK2VmmFsVmmMmapDisjoint6IsStackValid off = false

end Autoprize
