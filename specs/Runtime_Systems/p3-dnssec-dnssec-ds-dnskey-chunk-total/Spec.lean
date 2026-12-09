namespace Autoprize

def PDnssecDsDnskey3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnssecDsDnskey3SumChunks (cs ++ [c]) = PDnssecDsDnskey3SumChunks cs + c

end Autoprize
