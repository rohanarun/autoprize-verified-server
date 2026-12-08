namespace Autoprize

def hasKey (k : Nat) : List (Nat × Nat) -> Bool
  | [] => false
  | (k', _) :: rest => decide (k' = k) || hasKey k rest

def stepHttpWal (wal : List (Nat × Nat)) (req : Nat × Nat) : List (Nat × Nat) :=
  if hasKey req.1 wal then wal else req :: wal

def runHttpWal (reqs : List (Nat × Nat)) : List (Nat × Nat) :=
  reqs.foldl stepHttpWal []

def distinctKeys : List (Nat × Nat) -> Prop
  | [] => True
  | (k, _) :: rest => hasKey k rest = false ∧ distinctKeys rest

def Statement : Prop :=
  ∀ (reqs : List (Nat × Nat)),
    let wf := runHttpWal reqs
    distinctKeys wf ∧
    ∀ k v, hasKey k wf = true -> stepHttpWal wf (k, v) = wf

end Autoprize
