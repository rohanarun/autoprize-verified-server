namespace Autoprize

inductive OCSPStatus where
  | good
  | revoked
  | unknown
  deriving DecidableEq, Repr

structure OCSPResp where
  status : OCSPStatus
  thisUpdate : Nat
  nextUpdate : Nat
  deriving DecidableEq, Repr

def ocspFresh (maxSpan now : Nat) (r : OCSPResp) : Bool :=
  decide (r.thisUpdate <= now) &&
  decide (now <= r.nextUpdate) &&
  decide (r.nextUpdate - r.thisUpdate <= maxSpan)

def checkStaple (mustStaple : Bool) (maxSpan now : Nat) (staple : Option OCSPResp) : Bool :=
  match staple with
  | none => !mustStaple
  | some r =>
    match r.status with
    | OCSPStatus.revoked => false
    | OCSPStatus.good => ocspFresh maxSpan now r || !mustStaple
    | OCSPStatus.unknown => !mustStaple

def Statement : Prop :=
  (∀ (ms : Bool) (maxSpan now : Nat) (r : OCSPResp),
    r.status = OCSPStatus.revoked → checkStaple ms maxSpan now (some r) = false) ∧
  (∀ (maxSpan now : Nat),
    checkStaple true maxSpan now none = false) ∧
  (∀ (ms : Bool) (s1 s2 now : Nat) (o : Option OCSPResp),
    s1 <= s2 → checkStaple ms s1 now o = true → checkStaple ms s2 now o = true)

end Autoprize
