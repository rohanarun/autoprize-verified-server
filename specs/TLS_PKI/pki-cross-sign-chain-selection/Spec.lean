namespace Autoprize

structure CandidateChain where
  anchorId : Nat
  minNotAfter : Nat
  maxNotBefore : Nat
  deriving DecidableEq, Repr

def isChainValid (trustStore : List Nat) (now : Nat) (ch : CandidateChain) : Bool :=
  trustStore.contains ch.anchorId &&
  decide (ch.maxNotBefore <= now) &&
  decide (now <= ch.minNotAfter)

def selectValidChain (trustStore : List Nat) (now : Nat) (cs : List CandidateChain) : Option CandidateChain :=
  cs.find? (isChainValid trustStore now)

def Statement : Prop :=
  ∀ (ts : List Nat) (now : Nat) (cs : List CandidateChain),
    (∃ ch, selectValidChain ts now cs = some ch) ↔
      (∃ ch, ch ∈ cs ∧ isChainValid ts now ch = true)

end Autoprize
