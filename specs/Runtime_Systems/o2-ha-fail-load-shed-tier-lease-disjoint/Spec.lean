namespace Autoprize

def Statement : Prop :=
  ∀ oldExp skew newStart : Nat, oldExp + skew < newStart → oldExp < newStart

end Autoprize
