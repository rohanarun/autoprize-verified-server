namespace Autoprize

structure InboundWh where
  eventId : Nat
  ts      : Nat
  body    : Nat
  sig     : Nat

structure WhPipeState where
  seen     : List Nat
  auditLog : List Nat

def stepWhPipe (M : Nat -> Nat -> Nat -> Nat) (secret tol now : Nat)
    (s : WhPipeState) (w : InboundWh) : WhPipeState :=
  if decide (w.sig = M secret w.ts w.body) &&
     decide (now ≤ w.ts + tol) &&
     decide (w.ts ≤ now + tol) &&
     !(s.seen.contains w.eventId) then
    { seen := w.eventId :: s.seen, auditLog := w.eventId :: s.auditLog }
  else
    s

def runWhPipe (M : Nat -> Nat -> Nat -> Nat) (secret tol now : Nat)
    (ws : List InboundWh) : WhPipeState :=
  ws.foldl (stepWhPipe M secret tol now) { seen := [], auditLog := [] }

def noDupIds : List Nat -> Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ noDupIds xs

def Statement : Prop :=
  ∀ (M : Nat -> Nat -> Nat -> Nat) (secret tol now : Nat) (ws : List InboundWh),
    let sf := runWhPipe M secret tol now ws
    sf.auditLog = sf.seen ∧
    noDupIds sf.seen ∧
    ∀ w, w.eventId ∈ sf.seen -> stepWhPipe M secret tol now sf w = sf

end Autoprize
