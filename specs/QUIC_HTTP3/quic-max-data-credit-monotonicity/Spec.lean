namespace Autoprize

structure MaxDataState where
  maxData   : Nat
  totalSent : Nat
  deriving DecidableEq

inductive Step : MaxDataState -> MaxDataState -> Prop where
  | recvMaxData (s : MaxDataState) (advertised : Nat) :
      Step s { s with maxData := max s.maxData advertised }
  | sendStreamBytes (s : MaxDataState) (n : Nat) :
      s.totalSent + n ≤ s.maxData ->
      Step s { s with totalSent := s.totalSent + n }

inductive Reachable (initMax : Nat) : MaxDataState -> Prop where
  | base : Reachable initMax { maxData := initMax, totalSent := 0 }
  | step {s s' : MaxDataState} : Reachable initMax s -> Step s s' -> Reachable initMax s'

def Statement : Prop :=
  ∀ initMax s, Reachable initMax s ->
    initMax ≤ s.maxData ∧ s.totalSent ≤ s.maxData

end Autoprize
