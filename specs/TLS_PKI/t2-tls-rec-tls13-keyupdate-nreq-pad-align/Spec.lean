namespace Autoprize

def PTls13KeyupdateNreq2Padded (n : Nat) : Nat := ((n + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ n : Nat, n ≤ PTls13KeyupdateNreq2Padded n ∧ PTls13KeyupdateNreq2Padded n < n + 1

end Autoprize
