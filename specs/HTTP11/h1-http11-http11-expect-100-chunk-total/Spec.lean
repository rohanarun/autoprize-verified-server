namespace Autoprize

def PHttp11Expect1003SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PHttp11Expect1003SumChunks (cs ++ [c]) = PHttp11Expect1003SumChunks cs + c

end Autoprize
