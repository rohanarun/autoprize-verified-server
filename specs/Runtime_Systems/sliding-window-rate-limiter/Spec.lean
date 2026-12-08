namespace Autoprize

/-- Keep only timestamps strictly inside the sliding window (now - window, now]. -/
def prune (window now : Nat) (log : List Nat) : List Nat :=
  log.filter (fun ts => decide (now < ts + window))

/-- Process one request at timestamp `now`: returns (admitted, updatedLog). -/
def checkReq (limit window now : Nat) (log : List Nat) : Bool × List Nat :=
  let active := prune window now log
  if active.length < limit then
    (true, now :: active)
  else
    (false, active)

structure State where
  lastTime : Nat
  log      : List Nat
  admitted : List Nat   -- all historically admitted timestamps

def initState : State :=
  { lastTime := 0, log := [], admitted := [] }

def onArrive (limit window now : Nat) (s : State) : State :=
  let res := checkReq limit window now s.log
  { lastTime := now
    log      := res.2
    admitted := if res.1 then now :: s.admitted else s.admitted }

inductive Step (limit window : Nat) : State -> State -> Prop where
  | arrive (s : State) (now : Nat)
      (hMono : s.lastTime ≤ now) :
      Step limit window s (onArrive limit window now s)

inductive Reachable (limit window : Nat) : State -> Prop where
  | init : Reachable limit window initState
  | step {s s' : State} : Reachable limit window s -> Step limit window s s' -> Reachable limit window s'

/-- Sliding-Window Exactness:
    In every reachable state, the active log equals prune(admitted) and has length <= limit,
    so at most `limit` admitted requests ever fall within the active sliding window. -/
def Statement : Prop :=
  ∀ (limit window : Nat), window ≥ 1 ->
    ∀ s, Reachable limit window s ->
      s.log.length ≤ limit ∧
      (s.admitted.filter (fun ts => decide (s.lastTime < ts + window))).length ≤ limit

end Autoprize
