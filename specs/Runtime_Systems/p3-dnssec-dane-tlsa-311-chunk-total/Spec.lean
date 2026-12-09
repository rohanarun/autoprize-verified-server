namespace Autoprize

def PDaneTlsa3113SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDaneTlsa3113SumChunks (cs ++ [c]) = PDaneTlsa3113SumChunks cs + c

end Autoprize
