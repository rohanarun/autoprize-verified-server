namespace Autoprize

structure WsUpgradeReq where
  isGet       : Bool
  isHttp11    : Bool
  hasUpgrade  : Bool
  hasConnUp   : Bool
  wsVersion   : Nat
  keyNonEmpty : Bool
  deriving DecidableEq

def validWsUpgrade (r : WsUpgradeReq) : Bool :=
  r.isGet && r.isHttp11 && r.hasUpgrade && r.hasConnUp && (r.wsVersion == 13) && r.keyNonEmpty

structure WsState where
  upgraded       : Bool
  acceptedFrames : List (Bool × Nat) -- (masked, payloadLen)
  deriving DecidableEq

inductive Step : WsState -> WsState -> Prop where
  | doUpgrade (s : WsState) (r : WsUpgradeReq) :
      s.upgraded = false -> validWsUpgrade r = true ->
      Step s { s with upgraded := true }
  | recvClientFrame (s : WsState) (masked : Bool) (len : Nat) :
      s.upgraded = true -> masked = true ->
      Step s { s with acceptedFrames := (masked, len) :: s.acceptedFrames }

inductive Reachable : WsState -> Prop where
  | base : Reachable { upgraded := false, acceptedFrames := [] }
  | step {s s' : WsState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (s.upgraded = false -> s.acceptedFrames = []) ∧
    (∀ fr ∈ s.acceptedFrames, fr.1 = true)

end Autoprize
