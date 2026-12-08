namespace Autoprize

structure SpiffeId where
  trustDomain : Nat
  ns : Nat
  sa : Nat
  deriving DecidableEq, Repr

structure Principal where
  ns : Nat
  sa : Nat
  deriving DecidableEq, Repr

def authorizeSpiffe (expectedDomain : Nat) (allowlist : List Principal) (peer : SpiffeId) : Bool :=
  (peer.trustDomain == expectedDomain) && decide ({ ns := peer.ns, sa := peer.sa } ∈ allowlist)

def Statement : Prop :=
  ∀ (expectedDomain : Nat) (allowlist : List Principal) (peer : SpiffeId),
    (authorizeSpiffe expectedDomain allowlist peer = true ↔
      peer.trustDomain = expectedDomain ∧ { ns := peer.ns, sa := peer.sa } ∈ allowlist) ∧
    (peer.trustDomain ≠ expectedDomain → authorizeSpiffe expectedDomain allowlist peer = false)

end Autoprize