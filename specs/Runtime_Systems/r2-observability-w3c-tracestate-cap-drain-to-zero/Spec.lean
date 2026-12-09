namespace Autoprize

def PW3cTracestateCap6Drain : Nat → Nat → Nat
  | 0, active => active
  | k + 1, active => PW3cTracestateCap6Drain k (active - 1)

def Statement : Prop :=
  ∀ n : Nat, PW3cTracestateCap6Drain n n = 0

end Autoprize
