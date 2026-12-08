namespace Autoprize

structure SpanCtx where
  hasParent : Bool
  sampled   : Bool

def parentBasedSample (parent : SpanCtx) (localDecision : Bool) : SpanCtx :=
  if parent.hasParent then
    { hasParent := true, sampled := parent.sampled }
  else
    { hasParent := true, sampled := localDecision }

def propagateChain (root : SpanCtx) (localDecisions : List Bool) : SpanCtx :=
  localDecisions.foldl parentBasedSample root

def Statement : Prop :=
  ∀ (root : SpanCtx) (decisions : List Bool),
    root.hasParent = true ->
    (propagateChain root decisions).sampled = root.sampled ∧
    (propagateChain root decisions).hasParent = true

end Autoprize
