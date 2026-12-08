namespace Autoprize

def tls13Version : Nat := 0x0304

def selectTls13 (clientVersions serverVersions : List Nat) : Option Nat :=
  if clientVersions.contains tls13Version && serverVersions.contains tls13Version then
    some tls13Version
  else
    none

def Statement : Prop :=
  ∀ (cVers sVers : List Nat),
    (selectTls13 cVers sVers = some tls13Version ↔
      (tls13Version ∈ cVers ∧ tls13Version ∈ sVers)) ∧
    (∀ v, selectTls13 cVers sVers = some v → v = tls13Version)

end Autoprize