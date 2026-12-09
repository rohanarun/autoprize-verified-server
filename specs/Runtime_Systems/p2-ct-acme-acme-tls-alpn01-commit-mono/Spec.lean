namespace Autoprize

def PAcmeTlsAlpn012Advance (cur cand : Nat) : Nat := max cur cand

def PAcmeTlsAlpn012Run (cur : Nat) (cands : List Nat) : Nat :=
  cands.foldl PAcmeTlsAlpn012Advance cur

def Statement : Prop :=
  ∀ cands : List Nat, ∀ cur : Nat, cur ≤ PAcmeTlsAlpn012Run cur cands

end Autoprize
