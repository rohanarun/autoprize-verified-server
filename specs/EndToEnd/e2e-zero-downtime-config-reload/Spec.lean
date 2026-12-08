namespace Autoprize

structure ReqRecord where
  reqId    : Nat
  startGen : Nat
  endGen   : Nat
  deriving DecidableEq

structure ReloadState where
  activeGen : Nat
  inFlight  : List (Nat × Nat) -- (reqId, pinnedGen)
  completed : List ReqRecord
  deriving DecidableEq

inductive Step : ReloadState -> ReloadState -> Prop where
  | reloadCfg (s : ReloadState) :
      Step s { s with activeGen := s.activeGen + 1 }
  | startReq (s : ReloadState) (rid : Nat) :
      Step s { s with inFlight := (rid, s.activeGen) :: s.inFlight }
  | finishReq (s : ReloadState) (rid gen : Nat) :
      (rid, gen) ∈ s.inFlight ->
      Step s {
        activeGen := s.activeGen
        inFlight := s.inFlight.erase (rid, gen)
        completed := { reqId := rid, startGen := gen, endGen := gen } :: s.completed }

inductive Reachable : ReloadState -> Prop where
  | base : Reachable { activeGen := 0, inFlight := [], completed := [] }
  | step {s s' : ReloadState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ p ∈ s.inFlight, p.2 ≤ s.activeGen) ∧
    (∀ r ∈ s.completed, r.startGen = r.endGen ∧ r.endGen ≤ s.activeGen)

end Autoprize
