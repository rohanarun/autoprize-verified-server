namespace Autoprize

structure PolicyCounters where
  explicitPolicy : Nat
  inhibitAnyPolicy : Nat
  policyMapping : Nat
  deriving DecidableEq, Repr

structure PolicyExt where
  selfIssued : Bool
  reqExplicit : Option Nat
  inhibitAny : Option Nat
  inhibitMap : Option Nat
  deriving DecidableEq, Repr

def decUnless (selfIssued : Bool) (n : Nat) : Nat :=
  if selfIssued then n else n - 1

def applyMin (n : Nat) (opt : Option Nat) : Nat :=
  match opt with
  | none => n
  | some k => Nat.min n k

def stepPolicy (c : PolicyCounters) (e : PolicyExt) : PolicyCounters :=
  { explicitPolicy := applyMin (decUnless e.selfIssued c.explicitPolicy) e.reqExplicit
  , inhibitAnyPolicy := applyMin (decUnless e.selfIssued c.inhibitAnyPolicy) e.inhibitAny
  , policyMapping := applyMin (decUnless e.selfIssued c.policyMapping) e.inhibitMap }

def runPolicy (c : PolicyCounters) (es : List PolicyExt) : PolicyCounters :=
  es.foldl stepPolicy c

def Statement : Prop :=
  (∀ (c : PolicyCounters) (es : List PolicyExt),
    (runPolicy c es).explicitPolicy <= c.explicitPolicy ∧
    (runPolicy c es).inhibitAnyPolicy <= c.inhibitAnyPolicy ∧
    (runPolicy c es).policyMapping <= c.policyMapping) ∧
  (∀ (c : PolicyCounters) (es : List PolicyExt),
    c.policyMapping = 0 → (runPolicy c es).policyMapping = 0)

end Autoprize
