namespace Autoprize

def PHttp11BareLf3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PHttp11BareLf3SumChunks (cs ++ [c]) = PHttp11BareLf3SumChunks cs + c

end Autoprize
