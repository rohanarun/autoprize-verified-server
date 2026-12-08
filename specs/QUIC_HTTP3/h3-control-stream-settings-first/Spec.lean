namespace Autoprize

inductive H3CtrlFrame where
  | settings
  | goaway
  | maxPushId
  | cancelPush
  | dataFrame
  | headersFrame
  deriving DecidableEq, Repr

def stepCtrl (gotSettings : Bool) (f : H3CtrlFrame) : Option Bool :=
  match gotSettings, f with
  | false, H3CtrlFrame.settings => some true
  | false, _ => none
  | true, H3CtrlFrame.settings => none
  | true, H3CtrlFrame.dataFrame => none
  | true, H3CtrlFrame.headersFrame => none
  | true, _ => some true

def runCtrl : Bool → List H3CtrlFrame → Option Bool
  | st, [] => some st
  | st, f :: fs =>
    match stepCtrl st f with
    | none => none
    | some st' => runCtrl st' fs

def Statement : Prop :=
  ∀ (f : H3CtrlFrame) (fs : List H3CtrlFrame) (res : Bool),
    runCtrl false (f :: fs) = some res →
    f = H3CtrlFrame.settings ∧
    res = true ∧
    (∀ x, x ∈ fs → x ≠ H3CtrlFrame.settings ∧ x ≠ H3CtrlFrame.dataFrame ∧ x ≠ H3CtrlFrame.headersFrame)

end Autoprize
