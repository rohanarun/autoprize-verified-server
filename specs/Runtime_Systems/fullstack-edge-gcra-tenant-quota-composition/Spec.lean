namespace Autoprize

structure EdgeTenantState where
  tat  : Nat
  used : Nat

def stepEdgeTenant (T tau cap : Nat) (s : EdgeTenantState) (now : Nat) : EdgeTenantState :=
  if s.tat ≤ now + tau && s.used < cap then
    { tat := Nat.max now s.tat + T, used := s.used + 1 }
  else
    s

def runEdgeTenant (T tau cap tat0 : Nat) (ts : List Nat) : EdgeTenantState :=
  ts.foldl (stepEdgeTenant T tau cap) { tat := tat0, used := 0 }

def Statement : Prop :=
  ∀ (T tau cap tat0 : Nat) (ts : List Nat),
    let sf := runEdgeTenant T tau cap tat0 ts
    sf.used ≤ cap ∧ tat0 + sf.used * T ≤ sf.tat

end Autoprize
