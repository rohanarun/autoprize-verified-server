namespace Autoprize

structure AuditReq where
  authOk  : Bool
  eventId : Nat

def evalAuditChain (H : Nat -> Nat -> Nat) : Nat -> List Nat -> Nat
  | h, [] => h
  | h, e :: rest => evalAuditChain H (H h e) rest

def stepAuditGate (H : Nat -> Nat -> Nat) (st : Nat × List Nat) (r : AuditReq) :
    Nat × List Nat :=
  if r.authOk then
    (H st.1 r.eventId, st.2 ++ [r.eventId])
  else
    st

def runAuditGate (H : Nat -> Nat -> Nat) (root : Nat) (reqs : List AuditReq) :
    Nat × List Nat :=
  reqs.foldl (stepAuditGate H) (root, [])

def Statement : Prop :=
  ∀ (H : Nat -> Nat -> Nat) (root : Nat) (reqs : List AuditReq),
    let res := runAuditGate H root reqs
    res.1 = evalAuditChain H root res.2 ∧
    res.2.length = (reqs.filter (fun r => r.authOk)).length

end Autoprize
