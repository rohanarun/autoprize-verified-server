namespace Autoprize

def PDnssecAdBit3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnssecAdBit3SumChunks (cs ++ [c]) = PDnssecAdBit3SumChunks cs + c

end Autoprize
