namespace Autoprize

inductive PoolOp where
  | acceptClient
  | closeClient
  | checkoutDb
  | checkinDb

structure PoolState where
  maxClients    : Nat
  poolSize      : Nat
  activeClients : Nat
  activeDb      : Nat
  idleDb        : Nat

def stepPool (s : PoolState) : PoolOp -> PoolState
  | .acceptClient =>
      if s.activeClients < s.maxClients then
        { s with activeClients := s.activeClients + 1 }
      else s
  | .closeClient =>
      if 0 < s.activeClients then
        { s with activeClients := s.activeClients - 1 }
      else s
  | .checkoutDb =>
      if 0 < s.idleDb then
        { s with idleDb := s.idleDb - 1, activeDb := s.activeDb + 1 }
      else s
  | .checkinDb =>
      if 0 < s.activeDb then
        { s with activeDb := s.activeDb - 1, idleDb := s.idleDb + 1 }
      else s

def runPool (maxClients poolSize : Nat) (ops : List PoolOp) : PoolState :=
  ops.foldl stepPool
    { maxClients := maxClients, poolSize := poolSize, activeClients := 0
      activeDb := 0, idleDb := poolSize }

def Statement : Prop :=
  ∀ (maxClients poolSize : Nat) (ops : List PoolOp),
    let sf := runPool maxClients poolSize ops
    sf.activeDb + sf.idleDb = poolSize ∧
    sf.activeClients ≤ maxClients ∧
    sf.activeClients + sf.activeDb ≤ maxClients + poolSize

end Autoprize
