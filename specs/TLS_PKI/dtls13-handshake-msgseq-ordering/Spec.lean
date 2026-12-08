namespace Autoprize

structure MsgOrderState where
  nextExpected : Nat
  delivered : List Nat

inductive MsgOrderStep : MsgOrderState → MsgOrderState → Prop where
  | deliver (s : MsgOrderState) :
      MsgOrderStep s { nextExpected := s.nextExpected + 1, delivered := s.nextExpected :: s.delivered }

inductive MsgOrderReach : MsgOrderState → Prop where
  | init : MsgOrderReach { nextExpected := 0, delivered := [] }
  | step {s1 s2} : MsgOrderReach s1 → MsgOrderStep s1 s2 → MsgOrderReach s2

def Statement : Prop :=
  ∀ s : MsgOrderState,
    MsgOrderReach s →
    s.delivered.length = s.nextExpected ∧
    (∀ m ∈ s.delivered, m < s.nextExpected) ∧
    (∀ m, m < s.nextExpected → m ∈ s.delivered)

end Autoprize