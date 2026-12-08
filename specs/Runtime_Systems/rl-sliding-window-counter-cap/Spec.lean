namespace Autoprize

def pruneLog (win now : Nat) (log : List Nat) : List Nat :=
  log.filter (fun ts => decide (now ≤ ts + win))

def stepWindow (win limit : Nat) (log : List Nat) (now : Nat) : List Nat :=
  let active := pruneLog win now log
  if active.length < limit then now :: active else active

def runWindow (win limit : Nat) (arrivals : List Nat) : List Nat :=
  arrivals.foldl (stepWindow win limit) []

def Statement : Prop :=
  ∀ (win limit : Nat) (arrivals : List Nat),
    (runWindow win limit arrivals).length ≤ limit ∧
    ∀ (log : List Nat) (now : Nat),
      (∀ ts, ts ∈ pruneLog win now log -> now ≤ ts + win) ∧
      (log.length ≤ limit -> (stepWindow win limit log now).length ≤ limit)

end Autoprize
