namespace Autoprize

structure IdemStore where
  cache     : List (Nat × Nat)
  execCount : Nat

def lookupKey : List (Nat × Nat) -> Nat -> Option Nat
  | [], _ => none
  | (k, v) :: rest, target => if k = target then some v else lookupKey rest target

def stepIdem (compute : Nat -> Nat) (s : IdemStore) (key : Nat) : IdemStore :=
  match lookupKey s.cache key with
  | some _ => s
  | none => { cache := (key, compute key) :: s.cache, execCount := s.execCount + 1 }

def runIdem (compute : Nat -> Nat) (keys : List Nat) : IdemStore :=
  keys.foldl (stepIdem compute) { cache := [], execCount := 0 }

def uniqueKeys : List (Nat × Nat) -> Prop
  | [] => True
  | (k, _) :: rest => lookupKey rest k = none ∧ uniqueKeys rest

def Statement : Prop :=
  ∀ (compute : Nat -> Nat) (keys : List Nat),
    let sf := runIdem compute keys
    sf.execCount = sf.cache.length ∧
    uniqueKeys sf.cache ∧
    ∀ k v, lookupKey sf.cache k = some v ->
      stepIdem compute sf k = sf

end Autoprize
