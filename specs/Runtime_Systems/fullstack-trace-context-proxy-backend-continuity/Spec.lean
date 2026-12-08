namespace Autoprize

structure TraceCtx where
  traceId      : Nat
  spanId       : Nat
  parentSpanId : Nat
  sampled      : Bool

def hopSpan (cur : TraceCtx) (newSpanId : Nat) : TraceCtx :=
  { traceId := cur.traceId
    spanId := newSpanId
    parentSpanId := cur.spanId
    sampled := cur.sampled }

def runHops (ingress : TraceCtx) (spanIds : List Nat) : TraceCtx :=
  spanIds.foldl hopSpan ingress

def Statement : Prop :=
  ∀ (ingress : TraceCtx) (spanIds : List Nat),
    let leaf := runHops ingress spanIds
    leaf.traceId = ingress.traceId ∧ leaf.sampled = ingress.sampled

end Autoprize
