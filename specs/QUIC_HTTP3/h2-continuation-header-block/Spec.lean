namespace Autoprize

inductive H2FrameKind where
  | dataFrame
  | headersFrame (endHeaders : Bool)
  | contFrame (endHeaders : Bool)
  deriving DecidableEq, Repr

def stepH2Frame (expectCont : Option Nat) (streamId : Nat) (kind : H2FrameKind) : Option (Option Nat) :=
  match expectCont with
  | some s =>
    match kind with
    | H2FrameKind.contFrame eh =>
      if streamId == s then some (if eh then none else some s) else none
    | _ => none
  | none =>
    match kind with
    | H2FrameKind.dataFrame => some none
    | H2FrameKind.headersFrame eh => some (if eh then none else some streamId)
    | H2FrameKind.contFrame _ => none

def Statement : Prop :=
  (∀ (s sid : Nat), stepH2Frame (some s) sid H2FrameKind.dataFrame = none) ∧
  (∀ (s sid : Nat) (eh : Bool), sid ≠ s → stepH2Frame (some s) sid (H2FrameKind.contFrame eh) = none) ∧
  (∀ (s : Nat), stepH2Frame (some s) s (H2FrameKind.contFrame true) = some none) ∧
  (∀ (sid : Nat) (eh : Bool), stepH2Frame none sid (H2FrameKind.contFrame eh) = none)

end Autoprize
