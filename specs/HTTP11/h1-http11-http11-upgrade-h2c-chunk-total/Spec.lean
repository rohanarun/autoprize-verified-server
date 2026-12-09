namespace Autoprize

def PHttp11UpgradeH2c3SumChunks (cs : List Nat) : Nat := cs.foldl (· + ·) 0

def Statement : Prop :=
  ∀ cs : List Nat, ∀ c : Nat, PHttp11UpgradeH2c3SumChunks (cs ++ [c]) = PHttp11UpgradeH2c3SumChunks cs + c

end Autoprize
