namespace Autoprize

structure Ticket where
  tid     : Nat
  origSni : Nat
  deriving DecidableEq

structure ResumeState where
  issued  : List Ticket
  resumed : List (Ticket × Nat) -- (ticket, requestedSni)
  deriving DecidableEq

inductive Step : ResumeState -> ResumeState -> Prop where
  | issueTicket (s : ResumeState) (t : Ticket) :
      Step s { s with issued := t :: s.issued }
  | resumeSession (s : ResumeState) (t : Ticket) (reqSni : Nat) :
      t ∈ s.issued -> reqSni = t.origSni ->
      Step s { s with resumed := (t, reqSni) :: s.resumed }

inductive Reachable : ResumeState -> Prop where
  | base : Reachable { issued := [], resumed := [] }
  | step {s s' : ResumeState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    ∀ r ∈ s.resumed, r.1 ∈ s.issued ∧ r.2 = r.1.origSni

end Autoprize
