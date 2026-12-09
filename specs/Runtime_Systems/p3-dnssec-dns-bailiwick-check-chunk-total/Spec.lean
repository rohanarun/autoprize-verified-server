namespace Autoprize

def PDnsBailiwickCheck3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PDnsBailiwickCheck3SumChunks (cs ++ [c]) = PDnsBailiwickCheck3SumChunks cs + c

end Autoprize
