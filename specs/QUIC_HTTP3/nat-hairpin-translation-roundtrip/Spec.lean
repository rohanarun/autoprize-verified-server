namespace Autoprize

structure Endpoint where
  ip : Nat
  port : Nat
  deriving DecidableEq, Repr

structure FlowPkt where
  src : Endpoint
  dst : Endpoint
  deriving DecidableEq, Repr

structure HairpinRule where
  clientEp : Endpoint
  vipEp : Endpoint
  natGwEp : Endpoint
  serverEp : Endpoint
  deriving DecidableEq, Repr

def hairpinForward (r : HairpinRule) (p : FlowPkt) : FlowPkt :=
  if p.src = r.clientEp ∧ p.dst = r.vipEp then
    { src := r.natGwEp, dst := r.serverEp }
  else p

def swapEndpoints (p : FlowPkt) : FlowPkt :=
  { src := p.dst, dst := p.src }

def hairpinReverse (r : HairpinRule) (p : FlowPkt) : FlowPkt :=
  if p.src = r.serverEp ∧ p.dst = r.natGwEp then
    { src := r.vipEp, dst := r.clientEp }
  else p

def Statement : Prop :=
  ∀ r : HairpinRule,
    let fwd := hairpinForward r { src := r.clientEp, dst := r.vipEp }
    let reply := swapEndpoints fwd
    let back := hairpinReverse r reply
    back.src = r.vipEp ∧ back.dst = r.clientEp

end Autoprize