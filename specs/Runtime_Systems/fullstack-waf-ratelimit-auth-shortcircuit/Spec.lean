namespace Autoprize

structure PipeReq where
  wafOk  : Bool
  rlOk   : Bool
  authOk : Bool

structure PipeCounters where
  wafBlocked  : Nat
  rlBlocked   : Nat
  authBlocked : Nat
  handled     : Nat

def stepPipe (c : PipeCounters) (r : PipeReq) : PipeCounters :=
  if !r.wafOk then { c with wafBlocked := c.wafBlocked + 1 }
  else if !r.rlOk then { c with rlBlocked := c.rlBlocked + 1 }
  else if !r.authOk then { c with authBlocked := c.authBlocked + 1 }
  else { c with handled := c.handled + 1 }

def runPipe (reqs : List PipeReq) : PipeCounters :=
  reqs.foldl stepPipe { wafBlocked := 0, rlBlocked := 0, authBlocked := 0, handled := 0 }

def Statement : Prop :=
  ∀ (reqs : List PipeReq),
    let cf := runPipe reqs
    cf.wafBlocked + cf.rlBlocked + cf.authBlocked + cf.handled = reqs.length ∧
    cf.handled = (reqs.filter (fun r => r.wafOk && r.rlOk && r.authOk)).length

end Autoprize
