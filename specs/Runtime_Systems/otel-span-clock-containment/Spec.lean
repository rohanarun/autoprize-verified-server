namespace Autoprize

structure SpanInterval where
  startTs : Nat
  endTs   : Nat

def containsInterval (parent child : SpanInterval) : Prop :=
  parent.startTs ≤ child.startTs ∧ child.startTs ≤ child.endTs ∧ child.endTs ≤ parent.endTs

def validSpanChain : SpanInterval -> List SpanInterval -> Prop
  | parent, [] => parent.startTs ≤ parent.endTs
  | parent, child :: rest => containsInterval parent child ∧ validSpanChain child rest

def leafSpan : SpanInterval -> List SpanInterval -> SpanInterval
  | cur, [] => cur
  | _, child :: rest => leafSpan child rest

def Statement : Prop :=
  ∀ (root : SpanInterval) (chain : List SpanInterval),
    validSpanChain root chain ->
    let leaf := leafSpan root chain
    root.startTs ≤ leaf.startTs ∧ leaf.startTs ≤ leaf.endTs ∧ leaf.endTs ≤ root.endTs

end Autoprize
