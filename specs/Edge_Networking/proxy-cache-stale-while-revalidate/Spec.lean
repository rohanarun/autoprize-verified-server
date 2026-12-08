namespace Autoprize

inductive CacheStatus where
  | fresh
  | staleRevalidating
  | expired
  deriving DecidableEq, Repr

structure CacheEntry where
  storedAt : Nat
  maxAge : Nat
  swr : Nat
  deriving DecidableEq, Repr

def evalCache (now : Nat) (e : CacheEntry) : CacheStatus :=
  if now < e.storedAt + e.maxAge then .fresh
  else if now < e.storedAt + e.maxAge + e.swr then .staleRevalidating
  else .expired

def canServeCached (now : Nat) (e : CacheEntry) : Bool :=
  match evalCache now e with
  | .expired => false
  | _ => true

def Statement : Prop :=
  (∀ (now : Nat) (e : CacheEntry),
    e.storedAt + e.maxAge + e.swr ≤ now → canServeCached now e = false) ∧
  (∀ (t1 t2 : Nat) (e : CacheEntry),
    t1 ≤ t2 → evalCache t1 e = .expired → evalCache t2 e = .expired) ∧
  (∀ (t1 t2 : Nat) (e : CacheEntry),
    t1 ≤ t2 → evalCache t2 e = .fresh → evalCache t1 e = .fresh)

end Autoprize