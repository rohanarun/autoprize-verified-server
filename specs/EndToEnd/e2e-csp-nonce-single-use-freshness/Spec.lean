namespace Autoprize

structure CspState where
  nextNonce : Nat
  responses : List (Nat × Nat) -- (respId, cspNonce)
  deriving DecidableEq

inductive Step : CspState -> CspState -> Prop where
  | emitResponse (s : CspState) (respId : Nat) :
      Step s { nextNonce := s.nextNonce + 1, responses := (respId, s.nextNonce) :: s.responses }

inductive Reachable : CspState -> Prop where
  | base : Reachable { nextNonce := 0, responses := [] }
  | step {s s' : CspState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ r ∈ s.responses, r.2 < s.nextNonce) ∧
    (s.responses.map Prod.snd).Nodup ∧
    s.responses.length = s.nextNonce

end Autoprize
