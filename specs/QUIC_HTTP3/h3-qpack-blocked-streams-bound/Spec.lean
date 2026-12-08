namespace Autoprize

def blockedCount (known : Nat) (rics : List Nat) : Nat :=
  (rics.filter (fun ric => decide (known < ric))).length

def Statement : Prop :=
  (∀ (k1 k2 : Nat) (rics : List Nat),
    k1 <= k2 → blockedCount k2 rics <= blockedCount k1 rics) ∧
  (∀ (k : Nat) (rics : List Nat),
    (∀ r, r ∈ rics → r <= k) → blockedCount k rics = 0)

end Autoprize
