namespace Autoprize

inductive RevStatus where
  | notRevoked
  | certHold
  | permanent
  deriving DecidableEq, Repr

inductive DeltaOp where
  | unchanged
  | hold
  | revokePerm
  | removeFromCRL
  deriving DecidableEq, Repr

def deltaApplicable (baseNum deltaBaseNum deltaNum : Nat) : Bool :=
  (deltaBaseNum == baseNum) && decide (baseNum < deltaNum)

def mergeStatus (base : RevStatus) (op : DeltaOp) : RevStatus :=
  match base, op with
  | RevStatus.permanent, _ => RevStatus.permanent
  | _, DeltaOp.revokePerm => RevStatus.permanent
  | _, DeltaOp.hold => RevStatus.certHold
  | RevStatus.certHold, DeltaOp.removeFromCRL => RevStatus.notRevoked
  | RevStatus.notRevoked, DeltaOp.removeFromCRL => RevStatus.notRevoked
  | s, DeltaOp.unchanged => s

def Statement : Prop :=
  (∀ (op : DeltaOp), mergeStatus RevStatus.permanent op = RevStatus.permanent) ∧
  (mergeStatus RevStatus.certHold DeltaOp.removeFromCRL = RevStatus.notRevoked) ∧
  (∀ (b db d : Nat), deltaApplicable b db d = true → db = b ∧ b < d)

end Autoprize
