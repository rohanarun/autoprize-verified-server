namespace Autoprize

structure Account where
  acctId : Nat
  pubKey : Nat
  deriving DecidableEq, Repr

structure RolloverReq where
  outerKey : Nat
  outerAcct : Nat
  innerKey : Nat
  innerAcct : Nat
  deriving DecidableEq, Repr

def applyRollover (acc : Account) (req : RolloverReq) : Option Account :=
  if req.outerKey == acc.pubKey &&
     req.outerAcct == acc.acctId &&
     req.innerAcct == acc.acctId &&
     req.innerKey != acc.pubKey then
    some { acc with pubKey := req.innerKey }
  else
    none

def Statement : Prop :=
  (∀ (acc acc' : Account) (req : RolloverReq),
    applyRollover acc req = some acc' →
    acc'.acctId = acc.acctId ∧ acc'.pubKey = req.innerKey ∧ acc'.pubKey ≠ acc.pubKey) ∧
  (∀ (acc : Account) (req : RolloverReq),
    req.outerAcct ≠ req.innerAcct → applyRollover acc req = none)

end Autoprize
