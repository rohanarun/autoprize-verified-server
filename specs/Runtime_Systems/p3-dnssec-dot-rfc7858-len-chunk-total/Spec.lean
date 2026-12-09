namespace Autoprize

def PDotRfc7858Len3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDotRfc7858Len3SumChunks (cs ++ [c]) = PDotRfc7858Len3SumChunks cs + c

end Autoprize
