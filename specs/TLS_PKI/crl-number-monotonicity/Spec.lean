namespace Autoprize

structure CRLMeta where
  crlNumber : Nat
  thisUpdate : Nat
  deriving DecidableEq, Repr

def applyCRLUpdate (cur cand : CRLMeta) : CRLMeta :=
  if cur.crlNumber <= cand.crlNumber && cur.thisUpdate <= cand.thisUpdate then
    cand
  else
    cur

def runCRLUpdates (cur : CRLMeta) (cands : List CRLMeta) : CRLMeta :=
  cands.foldl applyCRLUpdate cur

def Statement : Prop :=
  ∀ (cur : CRLMeta) (cands : List CRLMeta),
    cur.crlNumber <= (runCRLUpdates cur cands).crlNumber ∧
    cur.thisUpdate <= (runCRLUpdates cur cands).thisUpdate

end Autoprize
