namespace Autoprize

def PDnsQnameLen3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnsQnameLen3SumChunks (cs ++ [c]) = PDnsQnameLen3SumChunks cs + c

end Autoprize
