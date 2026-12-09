namespace Autoprize

def PDnsLabelLen3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnsLabelLen3SumChunks (cs ++ [c]) = PDnsLabelLen3SumChunks cs + c

end Autoprize
