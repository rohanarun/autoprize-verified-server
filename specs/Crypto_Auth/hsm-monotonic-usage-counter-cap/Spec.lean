namespace Autoprize

structure CounterKey where
  used : Nat
  auditLog : List Nat

inductive CounterStep (maxUses : Nat) : CounterKey → CounterKey → Prop where
  | exec (k : CounterKey) (opId : Nat) (h : k.used < maxUses) :
      CounterStep maxUses k { used := k.used + 1, auditLog := opId :: k.auditLog }

inductive CounterReach (maxUses : Nat) : CounterKey → Prop where
  | init : CounterReach maxUses { used := 0, auditLog := [] }
  | step {k1 k2} : CounterReach maxUses k1 → CounterStep maxUses k1 k2 → CounterReach maxUses k2

def Statement : Prop :=
  ∀ (maxUses : Nat) (k : CounterKey),
    CounterReach maxUses k →
    k.used ≤ maxUses ∧
    k.auditLog.length = k.used

end Autoprize