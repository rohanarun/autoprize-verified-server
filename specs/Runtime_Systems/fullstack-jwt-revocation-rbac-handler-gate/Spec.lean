namespace Autoprize

structure JwtReq where
  jti     : Nat
  exp     : Nat
  sigOk   : Bool
  hasPerm : Bool

structure GateState where
  revoked   : List Nat
  mutations : Nat

def handleJwt (now : Nat) (s : GateState) (r : JwtReq) : GateState :=
  if r.sigOk && decide (now < r.exp) && !(s.revoked.contains r.jti) && r.hasPerm then
    { s with mutations := s.mutations + 1 }
  else
    s

def revokeJti (s : GateState) (jti : Nat) : GateState :=
  { s with revoked := jti :: s.revoked }

def Statement : Prop :=
  ∀ (now : Nat) (s : GateState) (r : JwtReq),
    (r.jti ∈ s.revoked -> handleJwt now s r = s) ∧
    (r.exp ≤ now -> handleJwt now s r = s) ∧
    (handleJwt now (revokeJti s r.jti) r = revokeJti s r.jti)

end Autoprize
