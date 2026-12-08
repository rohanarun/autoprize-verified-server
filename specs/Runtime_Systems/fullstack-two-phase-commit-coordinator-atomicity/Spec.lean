namespace Autoprize

inductive TxOutcome where
  | committed
  | aborted
  deriving DecidableEq

structure ShardPair where
  shardA : TxOutcome
  shardB : TxOutcome

def run2pc (voteA voteB : Bool) : ShardPair :=
  if voteA && voteB then
    { shardA := .committed, shardB := .committed }
  else
    { shardA := .aborted, shardB := .aborted }

def Statement : Prop :=
  ∀ (voteA voteB : Bool),
    let res := run2pc voteA voteB
    res.shardA = res.shardB ∧
    (res.shardA = .committed ↔ voteA = true ∧ voteB = true)

end Autoprize
