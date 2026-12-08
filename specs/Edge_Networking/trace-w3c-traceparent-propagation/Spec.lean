namespace Autoprize

structure TraceHop where
  traceId : Nat
  spanId  : Nat
  parent  : Nat
  deriving DecidableEq

structure TraceState where
  rootTrace : Nat
  nextSpan  : Nat
  curSpan   : Nat
  hops      : List TraceHop
  deriving DecidableEq

inductive Step : TraceState -> TraceState -> Prop where
  | proxyHop (s : TraceState) :
      Step s {
        rootTrace := s.rootTrace
        nextSpan := s.nextSpan + 1
        curSpan := s.nextSpan
        hops := { traceId := s.rootTrace, spanId := s.nextSpan, parent := s.curSpan } :: s.hops }

inductive Reachable (tid : Nat) : TraceState -> Prop where
  | base : Reachable tid { rootTrace := tid, nextSpan := 1, curSpan := 0, hops := [] }
  | step {s s' : TraceState} : Reachable tid s -> Step s s' -> Reachable tid s'

def Statement : Prop :=
  ∀ tid s, Reachable tid s ->
    s.rootTrace = tid ∧
    s.curSpan < s.nextSpan ∧
    (∀ h ∈ s.hops, h.traceId = tid ∧ h.spanId < s.nextSpan ∧ h.parent < h.spanId) ∧
    (s.hops.map TraceHop.spanId).Nodup

end Autoprize
