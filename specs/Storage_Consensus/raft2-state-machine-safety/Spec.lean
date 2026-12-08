namespace Autoprize

def IsPrefixOf {α : Type} (p l : List α) : Prop :=
  ∃ s : List α, l = p ++ s

def Statement : Prop :=
  ∀ (committed logA logB : List Nat) (i : Nat)
    (hA : i < logA.length) (hB : i < logB.length),
    IsPrefixOf logA committed →
    IsPrefixOf logB committed →
    logA[i]'hA = logB[i]'hB

end Autoprize