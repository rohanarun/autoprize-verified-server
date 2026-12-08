namespace Autoprize

inductive Verdict where
  | pass
  | drop
  deriving DecidableEq

def xdpFilter (blocklist allowlist : List Nat) (srcIp : Nat) : Verdict :=
  if srcIp ∈ blocklist then .drop
  else if srcIp ∈ allowlist then .pass
  else .drop

def Statement : Prop :=
  ∀ (blocklist allowlist : List Nat) (ip : Nat),
    (ip ∈ blocklist -> xdpFilter blocklist allowlist ip = .drop) ∧
    (xdpFilter blocklist allowlist ip = .pass ↔ ip ∉ blocklist ∧ ip ∈ allowlist)

end Autoprize
