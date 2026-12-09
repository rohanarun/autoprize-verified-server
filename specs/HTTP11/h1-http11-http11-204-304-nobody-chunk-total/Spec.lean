namespace Autoprize

def PHttp11204304Nobody3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PHttp11204304Nobody3SumChunks (cs ++ [c]) = PHttp11204304Nobody3SumChunks cs + c

end Autoprize
