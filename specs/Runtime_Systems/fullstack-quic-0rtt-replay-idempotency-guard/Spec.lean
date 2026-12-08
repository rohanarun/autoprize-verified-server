namespace Autoprize

structure EarlyReq where
  is0Rtt       : Bool
  isSafeMethod : Bool
  idemKey      : Option Nat

structure H3State where
  seenKeys      : List Nat
  mutationsExec : Nat

def admitH3 (s : H3State) (req : EarlyReq) : H3State × Bool :=
  if req.isSafeMethod then
    (s, true)
  else if !req.is0Rtt then
    ({ s with mutationsExec := s.mutationsExec + 1 }, true)
  else
    match req.idemKey with
    | none => (s, false)
    | some k =>
        if s.seenKeys.contains k then
          (s, false)
        else
          ({ seenKeys := k :: s.seenKeys, mutationsExec := s.mutationsExec + 1 }, true)

def Statement : Prop :=
  ∀ (s : H3State) (req : EarlyReq),
    (req.is0Rtt = true -> req.isSafeMethod = false -> req.idemKey = none ->
      admitH3 s req = (s, false)) ∧
    (∀ k, req = { is0Rtt := true, isSafeMethod := false, idemKey := some k } ->
      (admitH3 s req).2 = true ->
      (admitH3 (admitH3 s req).1 req).2 = false)

end Autoprize
