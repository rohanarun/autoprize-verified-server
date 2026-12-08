namespace Autoprize

structure Sct where
  logId : Nat
  ts    : Nat
  sigOk : Bool
  deriving DecidableEq

def validScts (trustedLogs : List Nat) (now : Nat) (scts : List Sct) : List Sct :=
  scts.filter (fun s => s.sigOk && trustedLogs.contains s.logId && decide (s.ts ≤ now))

def uniqueLogIds (scts : List Sct) : List Nat :=
  (scts.map Sct.logId).eraseDups

def acceptCtPolicy (trustedLogs : List Nat) (now quorum : Nat) (scts : List Sct) : Bool :=
  decide (quorum ≤ (uniqueLogIds (validScts trustedLogs now scts)).length)

def Statement : Prop :=
  ∀ trustedLogs now quorum scts,
    acceptCtPolicy trustedLogs now quorum scts = true ->
    let vs := validScts trustedLogs now scts
    quorum ≤ (uniqueLogIds vs).length ∧
    (∀ s ∈ vs, s.sigOk = true ∧ s.logId ∈ trustedLogs ∧ s.ts ≤ now) ∧
    (uniqueLogIds vs).Nodup

end Autoprize
