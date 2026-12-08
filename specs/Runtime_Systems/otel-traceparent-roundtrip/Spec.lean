namespace Autoprize

structure Traceparent where
  version : Nat
  traceId : Nat
  spanId  : Nat
  flags   : Nat
  deriving DecidableEq

def base8 : Nat := 256
def base64 : Nat := 18446744073709551616

def encodeTraceparent (tp : Traceparent) : Nat :=
  tp.flags + base8 * (tp.spanId + base64 * (tp.version + base8 * tp.traceId))

def decodeTraceparent (n : Nat) : Traceparent :=
  let flags := n % base8
  let q1 := n / base8
  let spanId := q1 % base64
  let q2 := q1 / base64
  let version := q2 % base8
  let traceId := q2 / base8
  { version := version, traceId := traceId, spanId := spanId, flags := flags }

def Statement : Prop :=
  ∀ (tp : Traceparent),
    tp.flags < base8 ->
    tp.spanId < base64 ->
    tp.version < base8 ->
    decodeTraceparent (encodeTraceparent tp) = tp

end Autoprize
