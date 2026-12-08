namespace Autoprize

structure ResetState where
  peerTokens    : List Nat
  selfTokens    : List Nat
  closedByReset : Bool
  matchedToken  : Option Nat
  deriving DecidableEq

inductive Step : ResetState -> ResetState -> Prop where
  | addPeerToken (s : ResetState) (tok : Nat) :
      s.closedByReset = false -> tok ∉ s.selfTokens ->
      Step s { s with peerTokens := tok :: s.peerTokens }
  | addSelfToken (s : ResetState) (tok : Nat) :
      s.closedByReset = false -> tok ∉ s.peerTokens ->
      Step s { s with selfTokens := tok :: s.selfTokens }
  | recvReset (s : ResetState) (tok : Nat) :
      s.closedByReset = false -> tok ∈ s.peerTokens ->
      Step s { s with closedByReset := true, matchedToken := some tok }

inductive Reachable : ResetState -> Prop where
  | base : Reachable { peerTokens := [], selfTokens := [], closedByReset := false, matchedToken := none }
  | step {s s' : ResetState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ t, t ∈ s.peerTokens -> t ∉ s.selfTokens) ∧
    (∀ t, s.matchedToken = some t -> t ∈ s.peerTokens ∧ t ∉ s.selfTokens ∧ s.closedByReset = true)

end Autoprize
