namespace Autoprize

inductive CbEvent where
  | primaryCall (ok : Bool)
  | retryCall (ok : Bool)
  | resetBreaker

structure CbState where
  failThresh     : Nat
  maxRetries     : Nat
  isOpen         : Bool
  consecFails    : Nat
  retriesUsed    : Nat
  callsWhileOpen : Nat

def stepCb (s : CbState) : CbEvent -> CbState
  | .primaryCall ok =>
      if s.isOpen then s
      else if ok then { s with consecFails := 0 }
      else
        let nf := s.consecFails + 1
        { s with consecFails := nf, isOpen := decide (s.failThresh ≤ nf) }
  | .retryCall ok =>
      if s.isOpen || !(s.retriesUsed < s.maxRetries) then s
      else if ok then { s with consecFails := 0, retriesUsed := s.retriesUsed + 1 }
      else
        let nf := s.consecFails + 1
        { s with
            consecFails := nf
            retriesUsed := s.retriesUsed + 1
            isOpen := decide (s.failThresh ≤ nf) }
  | .resetBreaker =>
      { s with isOpen := false, consecFails := 0 }

def runCb (ft mr : Nat) (evs : List CbEvent) : CbState :=
  evs.foldl stepCb
    { failThresh := ft, maxRetries := mr, isOpen := false, consecFails := 0
      retriesUsed := 0, callsWhileOpen := 0 }

def Statement : Prop :=
  ∀ (ft mr : Nat) (evs : List CbEvent),
    let sf := runCb ft mr evs
    sf.retriesUsed ≤ mr ∧ sf.callsWhileOpen = 0

end Autoprize
