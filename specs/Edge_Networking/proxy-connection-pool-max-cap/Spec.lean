namespace Autoprize

structure ConnPool where
  maxConns : Nat
  maxPending : Nat
  activeConns : Nat
  pendingReqs : Nat
  deriving DecidableEq, Repr

inductive PoolOp : ConnPool → ConnPool → Prop where
  | openConn (p : ConnPool) (h : p.activeConns < p.maxConns) :
      PoolOp p { p with activeConns := p.activeConns + 1 }
  | queueReq (p : ConnPool) (hFull : p.activeConns = p.maxConns) (hQ : p.pendingReqs < p.maxPending) :
      PoolOp p { p with pendingReqs := p.pendingReqs + 1 }
  | releaseToQueued (p : ConnPool) (hAct : 0 < p.activeConns) (hQ : 0 < p.pendingReqs) :
      PoolOp p { p with pendingReqs := p.pendingReqs - 1 }
  | releaseIdle (p : ConnPool) (hAct : 0 < p.activeConns) (hNoQ : p.pendingReqs = 0) :
      PoolOp p { p with activeConns := p.activeConns - 1 }

inductive PoolOpReach : ConnPool → ConnPool → Prop where
  | refl (p : ConnPool) : PoolOpReach p p
  | step {p1 p2 p3 : ConnPool} : PoolOp p1 p2 → PoolOpReach p2 p3 → PoolOpReach p1 p3

def Statement : Prop :=
  ∀ (maxC maxP : Nat) (p : ConnPool),
    PoolOpReach { maxConns := maxC, maxPending := maxP, activeConns := 0, pendingReqs := 0 } p →
    p.activeConns ≤ maxC ∧ p.pendingReqs ≤ maxP

end Autoprize