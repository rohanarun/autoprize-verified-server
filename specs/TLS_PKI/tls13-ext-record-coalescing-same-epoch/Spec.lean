namespace Autoprize

structure HsMsg where
  epoch : Nat
  body : List UInt8

def coalesceByEpoch : List HsMsg → List (Nat × List (List UInt8))
  | [] => []
  | m :: rest =>
    match coalesceByEpoch rest with
    | [] => [(m.epoch, [m.body])]
    | (e, bs) :: groups =>
      if m.epoch == e then (e, m.body :: bs) :: groups
      else (m.epoch, [m.body]) :: (e, bs) :: groups

def flattenGroups : List (Nat × List (List UInt8)) → List HsMsg
  | [] => []
  | (e, bs) :: gs => bs.map (fun b => { epoch := e, body := b }) ++ flattenGroups gs

def Statement : Prop :=
  ∀ msgs : List HsMsg,
    flattenGroups (coalesceByEpoch msgs) = msgs ∧
    (∀ g ∈ coalesceByEpoch msgs, g.2.length > 0)

end Autoprize