namespace Autoprize

def PDaneTlsa2013SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDaneTlsa2013SumChunks (cs ++ [c]) = PDaneTlsa2013SumChunks cs + c

end Autoprize
