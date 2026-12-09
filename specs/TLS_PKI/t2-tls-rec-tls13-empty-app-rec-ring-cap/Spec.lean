namespace Autoprize

def PTls13EmptyAppRec4Enqueue (used add : Nat) : Nat :=
  if used + add ≤ 1024 then used + add else used

def Statement : Prop :=
  ∀ used add : Nat, used ≤ 1024 →
    PTls13EmptyAppRec4Enqueue used add ≤ 1024 ∧ used ≤ PTls13EmptyAppRec4Enqueue used add

end Autoprize
