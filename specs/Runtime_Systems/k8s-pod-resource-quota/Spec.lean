namespace Autoprize

structure Pod where
  pid : Nat
  cpu : Nat
  mem : Nat
  deriving DecidableEq

def sumCpu (ps : List Pod) : Nat := ps.foldl (fun a p => a + p.cpu) 0
def sumMem (ps : List Pod) : Nat := ps.foldl (fun a p => a + p.mem) 0

inductive Step (maxCpu maxMem : Nat) : List Pod -> List Pod -> Prop where
  | schedule (ps : List Pod) (p : Pod)
      (hCpu : sumCpu ps + p.cpu ≤ maxCpu)
      (hMem : sumMem ps + p.mem ≤ maxMem) :
      Step maxCpu maxMem ps (p :: ps)
  | terminate (ps : List Pod) (p : Pod) (pre post : List Pod)
      (hSplit : ps = pre ++ p :: post) :
      Step maxCpu maxMem ps (pre ++ post)

inductive Reachable (maxCpu maxMem : Nat) : List Pod -> Prop where
  | init : Reachable maxCpu maxMem []
  | step {a b : List Pod} : Reachable maxCpu maxMem a -> Step maxCpu maxMem a b -> Reachable maxCpu maxMem b

def Statement : Prop :=
  ∀ (maxCpu maxMem : Nat) (ps : List Pod),
    Reachable maxCpu maxMem ps ->
    sumCpu ps ≤ maxCpu ∧ sumMem ps ≤ maxMem

end Autoprize
