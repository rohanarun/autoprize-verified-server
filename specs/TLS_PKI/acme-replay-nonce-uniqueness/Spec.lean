namespace Autoprize

def removeAll (n : Nat) : List Nat → List Nat
  | [] => []
  | x :: xs => if x == n then removeAll n xs else x :: removeAll n xs

def consumeNonce (pool : List Nat) (n : Nat) : Option (List Nat) :=
  if pool.contains n then some (removeAll n pool) else none

def Statement : Prop :=
  (∀ (pool pool' : List Nat) (n : Nat),
    consumeNonce pool n = some pool' → consumeNonce pool' n = none) ∧
  (∀ (pool pool' : List Nat) (n : Nat),
    consumeNonce pool n = some pool' → pool'.length < pool.length)

end Autoprize
