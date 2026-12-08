namespace Autoprize

structure CertBundle where
  chainValid : Bool
  sctCount   : Nat
  sanHosts   : List Nat

def routeVhost (quorum : Nat) (cert : CertBundle) (tlsSni httpHost : Nat) : Option Nat :=
  if cert.chainValid && decide (quorum ≤ cert.sctCount) &&
     cert.sanHosts.contains tlsSni && decide (tlsSni = httpHost) then
    some httpHost
  else
    none

def Statement : Prop :=
  ∀ (quorum : Nat) (cert : CertBundle) (tlsSni httpHost vhost : Nat),
    routeVhost quorum cert tlsSni httpHost = some vhost ->
    cert.chainValid = true ∧
    quorum ≤ cert.sctCount ∧
    vhost ∈ cert.sanHosts ∧
    tlsSni = vhost ∧
    httpHost = vhost

end Autoprize
