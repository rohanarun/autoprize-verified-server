namespace Autoprize

inductive TierCharge where
  | endpoint (w : Nat)
  | otherUserEndpoint (w : Nat)
  | otherTenantUser (w : Nat)

structure ThreeTierState where
  epCap     : Nat
  userCap   : Nat
  tenantCap : Nat
  epUsed    : Nat
  userUsed  : Nat
  tenantUsed : Nat

def stepThreeTier (s : ThreeTierState) : TierCharge -> ThreeTierState
  | .endpoint w =>
      if s.epUsed + w ≤ s.epCap && s.userUsed + w ≤ s.userCap && s.tenantUsed + w ≤ s.tenantCap then
        { s with epUsed := s.epUsed + w, userUsed := s.userUsed + w, tenantUsed := s.tenantUsed + w }
      else s
  | .otherUserEndpoint w =>
      if s.userUsed + w ≤ s.userCap && s.tenantUsed + w ≤ s.tenantCap then
        { s with userUsed := s.userUsed + w, tenantUsed := s.tenantUsed + w }
      else s
  | .otherTenantUser w =>
      if s.tenantUsed + w ≤ s.tenantCap then
        { s with tenantUsed := s.tenantUsed + w }
      else s

def runThreeTier (ops : List TierCharge) (s : ThreeTierState) : ThreeTierState :=
  ops.foldl stepThreeTier s

def Statement : Prop :=
  ∀ (epC uC tC : Nat) (ops : List TierCharge),
    let s0 : ThreeTierState :=
      { epCap := epC, userCap := uC, tenantCap := tC, epUsed := 0, userUsed := 0, tenantUsed := 0 }
    let sf := runThreeTier ops s0
    sf.epUsed ≤ epC ∧ sf.userUsed ≤ uC ∧ sf.tenantUsed ≤ tC ∧
    sf.epUsed ≤ sf.userUsed ∧ sf.userUsed ≤ sf.tenantUsed

end Autoprize
