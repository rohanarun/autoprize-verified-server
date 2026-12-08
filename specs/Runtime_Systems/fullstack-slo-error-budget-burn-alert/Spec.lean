namespace Autoprize

def shouldAlert (minSample maxErrNum sloDenom total errors : Nat) : Bool :=
  decide (minSample ≤ total) && decide (total * maxErrNum < errors * sloDenom)

def Statement : Prop :=
  ∀ (minSample maxErrNum sloDenom total errors : Nat),
    (shouldAlert minSample maxErrNum sloDenom total errors = true ->
      minSample ≤ total ∧ 0 < errors ∧ total * maxErrNum < errors * sloDenom) ∧
    (shouldAlert minSample maxErrNum sloDenom total 0 = false) ∧
    (total < minSample -> shouldAlert minSample maxErrNum sloDenom total errors = false)

end Autoprize
