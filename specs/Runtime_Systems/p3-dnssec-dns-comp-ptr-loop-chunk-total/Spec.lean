namespace Autoprize

def PDnsCompPtrLoop3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnsCompPtrLoop3SumChunks (cs ++ [c]) = PDnsCompPtrLoop3SumChunks cs + c

end Autoprize
