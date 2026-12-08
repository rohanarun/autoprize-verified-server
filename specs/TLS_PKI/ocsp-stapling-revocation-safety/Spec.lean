namespace Autoprize

inductive OcspStatus where
  | good
  | revoked
  | unknown
  deriving DecidableEq

structure Staple where
  serial     : Nat
  status     : OcspStatus
  nextUpdate : Nat
  sigValid   : Bool
  deriving DecidableEq

def acceptStapledCert (now serial certNotAfter : Nat) (st : Option Staple) : Bool :=
  if now > certNotAfter then false
  else match st with
  | none => false
  | some s =>
      decide (s.serial = serial) &&
      s.sigValid &&
      decide (now ≤ s.nextUpdate) &&
      decide (s.status = .good)

def Statement : Prop :=
  ∀ (now serial certNotAfter : Nat) (st : Option Staple),
    acceptStapledCert now serial certNotAfter st = true ->
    now ≤ certNotAfter ∧
    ∃ s, st = some s ∧ s.serial = serial ∧ s.sigValid = true ∧ now ≤ s.nextUpdate ∧ s.status = .good

end Autoprize
