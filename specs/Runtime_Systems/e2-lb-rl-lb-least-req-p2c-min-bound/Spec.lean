namespace Autoprize

def PLbLeastReq7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PLbLeastReq7Pick l1 l2 ≤ l1 ∧ PLbLeastReq7Pick l1 l2 ≤ l2 ∧
    (PLbLeastReq7Pick l1 l2 = l1 ∨ PLbLeastReq7Pick l1 l2 = l2)

end Autoprize
