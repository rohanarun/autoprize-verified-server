namespace Autoprize

inductive StatusClass where
  | s2xx
  | s4xx
  | s5xx

structure HttpMetrics where
  totalReqs : Nat
  c2xx      : Nat
  c4xx      : Nat
  c5xx      : Nat

def recordStatus (m : HttpMetrics) : StatusClass -> HttpMetrics
  | .s2xx => { m with totalReqs := m.totalReqs + 1, c2xx := m.c2xx + 1 }
  | .s4xx => { m with totalReqs := m.totalReqs + 1, c4xx := m.c4xx + 1 }
  | .s5xx => { m with totalReqs := m.totalReqs + 1, c5xx := m.c5xx + 1 }

def runMetrics (xs : List StatusClass) : HttpMetrics :=
  xs.foldl recordStatus { totalReqs := 0, c2xx := 0, c4xx := 0, c5xx := 0 }

def Statement : Prop :=
  ∀ (xs : List StatusClass),
    let mf := runMetrics xs
    mf.totalReqs = xs.length ∧ mf.c2xx + mf.c4xx + mf.c5xx = mf.totalReqs

end Autoprize
