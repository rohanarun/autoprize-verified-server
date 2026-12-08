namespace Autoprize

structure State where
  nextLSN       : Nat
  flushedWalLSN : Nat
  memPageLSN    : Nat -> Nat
  diskPageLSN   : Nat -> Nat

def initState : State :=
  { nextLSN := 0, flushedWalLSN := 0, memPageLSN := fun _ => 0, diskPageLSN := fun _ => 0 }

inductive Step : State -> State -> Prop where
  | modifyPage (s : State) (pid : Nat) :
      Step s
        { s with
          nextLSN    := s.nextLSN + 1
          memPageLSN := fun p => if p = pid then s.nextLSN + 1 else s.memPageLSN p }
  | fsyncWal (s : State) (lsn : Nat)
      (hRange : s.flushedWalLSN ≤ lsn ∧ lsn ≤ s.nextLSN) :
      Step s { s with flushedWalLSN := lsn }
  | flushPage (s : State) (pid : Nat)
      (hWalRule : s.memPageLSN pid ≤ s.flushedWalLSN) :
      Step s { s with diskPageLSN := fun p => if p = pid then s.memPageLSN pid else s.diskPageLSN p }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    s.flushedWalLSN ≤ s.nextLSN ∧
    ∀ pid, s.diskPageLSN pid ≤ s.flushedWalLSN

end Autoprize
