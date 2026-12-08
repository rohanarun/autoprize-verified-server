namespace Autoprize

structure CacheCtrl where
  noStore : Bool
  sMaxAge : Option Nat
  maxAge : Option Nat
  deriving DecidableEq, Repr

def freshnessLifetime (isShared : Bool) (cc : CacheCtrl) : Nat :=
  if cc.noStore then 0
  else if isShared then
    match cc.sMaxAge with
    | some s => s
    | none => cc.maxAge.getD 0
  else
    cc.maxAge.getD 0

def isFresh (isShared : Bool) (cc : CacheCtrl) (age : Nat) : Bool :=
  (!cc.noStore) && decide (age < freshnessLifetime isShared cc)

def Statement : Prop :=
  (∀ (sh : Bool) (cc : CacheCtrl) (age : Nat),
    cc.noStore = true → isFresh sh cc age = false) ∧
  (∀ (cc : CacheCtrl) (s1 s2 : Option Nat) (age : Nat),
    isFresh false { cc with sMaxAge := s1 } age = isFresh false { cc with sMaxAge := s2 } age) ∧
  (∀ (sh : Bool) (cc : CacheCtrl) (a1 a2 : Nat),
    a1 <= a2 → isFresh sh cc a2 = true → isFresh sh cc a1 = true)

end Autoprize
