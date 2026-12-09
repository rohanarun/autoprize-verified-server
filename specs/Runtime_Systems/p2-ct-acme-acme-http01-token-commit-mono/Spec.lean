namespace Autoprize

def PAcmeHttp01Token2Advance (cur cand : Nat) : Nat := max cur cand

def PAcmeHttp01Token2Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PAcmeHttp01Token2Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PAcmeHttp01Token2Run cur cands

end Autoprize
