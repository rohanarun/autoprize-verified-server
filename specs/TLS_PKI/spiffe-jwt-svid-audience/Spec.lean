namespace Autoprize

structure JWTSVID where
  subTD : Nat
  aud : List Nat
  exp : Nat
  deriving DecidableEq, Repr

def verifyJWTSVID (verifierAud signingBundleTD now : Nat) (jwt : JWTSVID) : Bool :=
  jwt.aud.contains verifierAud &&
  (jwt.subTD == signingBundleTD) &&
  decide (now < jwt.exp)

def Statement : Prop :=
  (∀ (vAud td1 td2 now : Nat) (jwt : JWTSVID),
    jwt.subTD = td2 → td1 ≠ td2 → verifyJWTSVID vAud td1 now jwt = false) ∧
  (∀ (vAud td now : Nat) (jwt : JWTSVID),
    jwt.exp <= now → verifyJWTSVID vAud td now jwt = false) ∧
  (∀ (vAud td now : Nat) (jwt : JWTSVID),
    verifyJWTSVID vAud td now jwt = true →
    jwt.aud.contains vAud = true ∧ jwt.subTD = td ∧ now < jwt.exp)

end Autoprize
