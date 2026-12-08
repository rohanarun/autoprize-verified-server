namespace Autoprize

structure RefreshFamily where
  curTok        : Nat
  spent         : List Nat
  issued        : List Nat
  familyRevoked : Bool
  deriving DecidableEq

inductive Step : RefreshFamily -> RefreshFamily -> Prop where
  | rotateOk (s : RefreshFamily) :
      s.familyRevoked = false ->
      Step s {
        curTok := s.curTok + 1
        spent := s.curTok :: s.spent
        issued := (s.curTok + 1) :: s.issued
        familyRevoked := false }
  | detectReuse (s : RefreshFamily) (tok : Nat) :
      s.familyRevoked = false -> tok ∈ s.spent ->
      Step s { s with familyRevoked := true }

inductive Reachable : RefreshFamily -> Prop where
  | base : Reachable { curTok := 0, spent := [], issued := [0], familyRevoked := false }
  | step {s s' : RefreshFamily} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ t ∈ s.spent, t < s.curTok) ∧
    (∀ t ∈ s.issued, t ≤ s.curTok) ∧
    s.curTok ∉ s.spent ∧
    s.issued.Nodup ∧
    (s.familyRevoked = true -> ∀ s', ¬ Step s s')

end Autoprize
