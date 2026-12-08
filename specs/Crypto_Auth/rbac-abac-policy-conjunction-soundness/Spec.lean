namespace Autoprize

structure AbacReq where
  rbacOk            : Bool
  userClearance     : Nat
  resClassification : Nat
  ipAllowed         : Bool

def evalCombined (req : AbacReq) : Bool :=
  req.rbacOk && decide (req.resClassification ≤ req.userClearance) && req.ipAllowed

def Statement : Prop :=
  ∀ (req : AbacReq),
    (evalCombined req = true ↔
      req.rbacOk = true ∧ req.resClassification ≤ req.userClearance ∧ req.ipAllowed = true)

end Autoprize
