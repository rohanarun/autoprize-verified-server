namespace Autoprize

inductive TxEvent where
  | commitTx (auditId : Nat)
  | abortTx

structure AtomicAuditState where
  dbVersion : Nat
  auditLog  : List Nat

def stepAtomicAudit (s : AtomicAuditState) : TxEvent -> AtomicAuditState
  | .commitTx aid => { dbVersion := s.dbVersion + 1, auditLog := aid :: s.auditLog }
  | .abortTx => s

def countCommits : List TxEvent -> Nat
  | [] => 0
  | .commitTx _ :: rest => 1 + countCommits rest
  | .abortTx :: rest => countCommits rest

def runAtomicAudit (evs : List TxEvent) : AtomicAuditState :=
  evs.foldl stepAtomicAudit { dbVersion := 0, auditLog := [] }

def Statement : Prop :=
  ∀ (evs : List TxEvent),
    let sf := runAtomicAudit evs
    sf.auditLog.length = sf.dbVersion ∧ sf.dbVersion = countCommits evs

end Autoprize
