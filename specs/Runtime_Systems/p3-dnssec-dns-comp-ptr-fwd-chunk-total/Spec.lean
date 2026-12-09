namespace Autoprize

def PDnsCompPtrFwd3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnsCompPtrFwd3SumChunks (cs ++ [c]) = PDnsCompPtrFwd3SumChunks cs + c

end Autoprize
