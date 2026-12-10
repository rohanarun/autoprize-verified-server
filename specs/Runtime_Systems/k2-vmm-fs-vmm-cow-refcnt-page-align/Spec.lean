namespace Autoprize

def PK2VmmFsVmmCowRefcnt1AlignUp (a : Nat) : Nat := ((a + 1024 - 1) / 1024) * 1024

def Statement : Prop :=
  ∀ a : Nat, a ≤ PK2VmmFsVmmCowRefcnt1AlignUp a ∧ PK2VmmFsVmmCowRefcnt1AlignUp a % 1024 = 0

end Autoprize
