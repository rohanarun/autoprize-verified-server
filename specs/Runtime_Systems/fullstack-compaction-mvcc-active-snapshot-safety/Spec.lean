namespace Autoprize

structure MvccVer where
  commitTs : Nat
  val      : Nat
  deriving DecidableEq

def compactVersions (horizon : Nat) (vs : List MvccVer) : List MvccVer :=
  vs.filter (fun v => decide (horizon ≤ v.commitTs))

def Statement : Prop :=
  ∀ (horizon snapTs : Nat) (vs : List MvccVer),
    horizon ≤ snapTs ->
    (compactVersions horizon vs).length ≤ vs.length ∧
    ∀ v, v ∈ vs -> horizon ≤ v.commitTs -> v.commitTs ≤ snapTs ->
      v ∈ compactVersions horizon vs

end Autoprize
