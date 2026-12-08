namespace Autoprize

structure ClientCert where
  serial    : Nat
  subjectId : Nat
  caTrusted : Bool
  notAfter  : Nat

def authorizeMtls (crl : List Nat) (permsOf : Nat -> List Nat)
    (now reqPerm : Nat) (cert : ClientCert) : Bool :=
  cert.caTrusted &&
  decide (now < cert.notAfter) &&
  !(crl.contains cert.serial) &&
  (permsOf cert.subjectId).contains reqPerm

def Statement : Prop :=
  ∀ (crl : List Nat) (permsOf : Nat -> List Nat) (now reqPerm : Nat) (cert : ClientCert),
    authorizeMtls crl permsOf now reqPerm cert = true ->
    cert.caTrusted = true ∧
    now < cert.notAfter ∧
    cert.serial ∉ crl ∧
    reqPerm ∈ permsOf cert.subjectId

end Autoprize
