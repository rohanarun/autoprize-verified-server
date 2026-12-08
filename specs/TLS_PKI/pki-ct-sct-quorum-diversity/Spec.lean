namespace Autoprize

structure SCT where
  logId : Nat
  operatorId : Nat
  deriving DecidableEq, Repr

def insertUnique (x : Nat) (xs : List Nat) : List Nat :=
  if xs.contains x then xs else x :: xs

def distinctOps (scts : List SCT) : List Nat :=
  scts.foldl (fun acc s => insertUnique s.operatorId acc) []

def meetsQuorum (k : Nat) (scts : List SCT) : Prop :=
  k <= (distinctOps scts).length

def Statement : Prop :=
  (∀ (scts : List SCT), (distinctOps scts).length <= scts.length) ∧
  (∀ (k : Nat) (s1 s2 : List SCT), meetsQuorum k s1 → meetsQuorum k (s1 ++ s2))

end Autoprize
