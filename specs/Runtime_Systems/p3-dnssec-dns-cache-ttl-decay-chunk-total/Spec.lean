namespace Autoprize

def PDnsCacheTtlDecay3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnsCacheTtlDecay3SumChunks (cs ++ [c]) = PDnsCacheTtlDecay3SumChunks cs + c

end Autoprize
