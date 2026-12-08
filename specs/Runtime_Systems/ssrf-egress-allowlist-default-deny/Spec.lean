namespace Autoprize

def egressPermitted (allowlist blocklist : List Nat) (ip : Nat) : Bool :=
  decide (ip ∈ allowlist) && !decide (ip ∈ blocklist)

def Statement : Prop :=
  (∀ (blocklist : List Nat) (ip : Nat), egressPermitted [] blocklist ip = false) ∧
  (∀ (allowlist blocklist : List Nat) (ip : Nat),
    ip ∈ blocklist → egressPermitted allowlist blocklist ip = false) ∧
  (∀ (allowlist blocklist : List Nat) (b ip : Nat),
    egressPermitted allowlist (b :: blocklist) ip = true →
    egressPermitted allowlist blocklist ip = true)

end Autoprize