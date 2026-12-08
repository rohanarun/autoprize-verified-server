namespace Autoprize

inductive OrderStatus where
  | pending
  | ready
  | processing
  | valid
  | invalid
  deriving DecidableEq, Repr

inductive OrderStep : OrderStatus → OrderStatus → Prop where
  | authzDone : OrderStep OrderStatus.pending OrderStatus.ready
  | finalize : OrderStep OrderStatus.ready OrderStatus.processing
  | issued : OrderStep OrderStatus.processing OrderStatus.valid
  | failPending : OrderStep OrderStatus.pending OrderStatus.invalid
  | failReady : OrderStep OrderStatus.ready OrderStatus.invalid
  | failProc : OrderStep OrderStatus.processing OrderStatus.invalid

inductive OrderReach : OrderStatus → OrderStatus → Prop where
  | refl (s : OrderStatus) : OrderReach s s
  | step {a b c : OrderStatus} : OrderStep a b → OrderReach b c → OrderReach a c

def Statement : Prop :=
  (∀ s, OrderReach OrderStatus.valid s → s = OrderStatus.valid) ∧
  (∀ s, OrderReach OrderStatus.invalid s → s = OrderStatus.invalid) ∧
  (¬ OrderReach OrderStatus.processing OrderStatus.ready) ∧
  (¬ OrderReach OrderStatus.processing OrderStatus.pending)

end Autoprize
