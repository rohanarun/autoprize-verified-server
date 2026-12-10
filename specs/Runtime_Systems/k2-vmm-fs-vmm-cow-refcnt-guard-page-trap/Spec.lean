namespace Autoprize

def PK2VmmFsVmmCowRefcnt6IsStackValid (off : Nat) : Bool := decide (1024 ≤ off)

def Statement : Prop :=
  ∀ off : Nat, off < 1024 → PK2VmmFsVmmCowRefcnt6IsStackValid off = false

end Autoprize
