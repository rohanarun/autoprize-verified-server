namespace Autoprize

def PDnsTcTcpFallback3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnsTcTcpFallback3SumChunks (cs ++ [c]) = PDnsTcTcpFallback3SumChunks cs + c

end Autoprize
