namespace Autoprize

structure WafReq where
  headerLens : List Nat
  bodyLen    : Nat
  deriving DecidableEq

structure WafLimits where
  maxCount : Nat
  maxHdrB  : Nat
  maxBodyB : Nat
  deriving DecidableEq

def wafAllow (lim : WafLimits) (r : WafReq) : Bool :=
  decide (r.headerLens.length ≤ lim.maxCount ∧ r.headerLens.sum ≤ lim.maxHdrB ∧ r.bodyLen ≤ lim.maxBodyB)

def wafFilter (lim : WafLimits) (reqs : List WafReq) : List WafReq :=
  reqs.filter (wafAllow lim)

def Statement : Prop :=
  ∀ lim reqs r,
    (r ∈ wafFilter lim reqs ↔
      r ∈ reqs ∧ r.headerLens.length ≤ lim.maxCount ∧ r.headerLens.sum ≤ lim.maxHdrB ∧ r.bodyLen ≤ lim.maxBodyB)

end Autoprize
