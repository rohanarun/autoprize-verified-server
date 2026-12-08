namespace Autoprize

structure SettingsQueue where
  pending : List Nat
  sent : Nat
  acked : Nat
  deriving DecidableEq, Repr

inductive SettingsOp where
  | send (val : Nat)
  | ack
  deriving DecidableEq, Repr

def stepSettings (q : SettingsQueue) (op : SettingsOp) : SettingsQueue :=
  match op with
  | SettingsOp.send v =>
    { pending := q.pending ++ [v], sent := q.sent + 1, acked := q.acked }
  | SettingsOp.ack =>
    match q.pending with
    | [] => q
    | _ :: rest => { pending := rest, sent := q.sent, acked := q.acked + 1 }

def runSettings (ops : List SettingsOp) : SettingsQueue :=
  ops.foldl stepSettings { pending := [], sent := 0, acked := 0 }

def Statement : Prop :=
  ∀ (ops : List SettingsOp),
    let q := runSettings ops
    q.pending.length + q.acked = q.sent ∧ q.acked <= q.sent

end Autoprize
