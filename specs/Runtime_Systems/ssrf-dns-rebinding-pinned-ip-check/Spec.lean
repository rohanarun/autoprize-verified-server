namespace Autoprize

structure RebindState where
  dnsAnswer : Nat
  pinnedIp : Option Nat
  connectedIps : List Nat
  deriving DecidableEq, Repr

inductive RebindStep (isPublic : Nat → Bool) : RebindState → RebindState → Prop where
  | dnsMutate (s : RebindState) (newIp : Nat) :
      RebindStep isPublic s { s with dnsAnswer := newIp }
  | resolveAndPin (s : RebindState) (hPub : isPublic s.dnsAnswer = true) :
      RebindStep isPublic s { s with pinnedIp := some s.dnsAnswer }
  | connectPinned (s : RebindState) (ip : Nat) (hPin : s.pinnedIp = some ip) :
      RebindStep isPublic s { s with connectedIps := ip :: s.connectedIps, pinnedIp := none }

inductive RebindReach (isPublic : Nat → Bool) : RebindState → RebindState → Prop where
  | refl (s : RebindState) : RebindReach isPublic s s
  | step {s1 s2 s3 : RebindState} : RebindStep isPublic s1 s2 → RebindReach isPublic s2 s3 → RebindReach isPublic s1 s3

def Statement : Prop :=
  ∀ (isPublic : Nat → Bool) (initDns : Nat) (s : RebindState),
    RebindReach isPublic { dnsAnswer := initDns, pinnedIp := none, connectedIps := [] } s →
    (∀ ip : Nat, s.pinnedIp = some ip → isPublic ip = true) ∧
    (∀ ip : Nat, ip ∈ s.connectedIps → isPublic ip = true)

end Autoprize