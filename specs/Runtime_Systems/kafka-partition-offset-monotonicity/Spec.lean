namespace Autoprize

structure State where
  log         : List Nat
  hwm         : Nat
  consumerOff : Nat

def initState : State :=
  { log := [], hwm := 0, consumerOff := 0 }

inductive Step : State -> State -> Prop where
  | produce (s : State) (msg : Nat) :
      Step s { s with log := s.log ++ [msg] }
  | advanceHWM (s : State) (newHwm : Nat)
      (hMono : s.hwm ≤ newHwm)
      (hBound : newHwm ≤ s.log.length) :
      Step s { s with hwm := newHwm }
  | commitConsumer (s : State) (off : Nat)
      (hMono : s.consumerOff ≤ off)
      (hHWM : off ≤ s.hwm) :
      Step s { s with consumerOff := off }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

inductive MultiStep : State -> State -> Prop where
  | refl (s : State) : MultiStep s s
  | step {a b c : State} : Step a b -> MultiStep b c -> MultiStep a c

def Statement : Prop :=
  (∀ s, Reachable s -> s.consumerOff ≤ s.hwm ∧ s.hwm ≤ s.log.length) ∧
  (∀ s s', Reachable s -> MultiStep s s' ->
    ∀ off v, off < s.hwm -> s.log[off]? = some v -> s'.log[off]? = some v)

end Autoprize
