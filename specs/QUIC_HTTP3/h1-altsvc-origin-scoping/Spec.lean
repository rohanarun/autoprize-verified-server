namespace Autoprize

structure AltSvcEntry where
  origin : Nat
  altHost : Nat
  expiresAt : Nat
  deriving DecidableEq, Repr

def clearOrigin (o : Nat) (cache : List AltSvcEntry) : List AltSvcEntry :=
  cache.filter (fun e => e.origin != o)

def activeFor (o now : Nat) (cache : List AltSvcEntry) : List AltSvcEntry :=
  cache.filter (fun e => (e.origin == o) && decide (now < e.expiresAt))

def Statement : Prop :=
  (∀ (o now : Nat) (cache : List AltSvcEntry),
    activeFor o now (clearOrigin o cache) = []) ∧
  (∀ (o1 o2 now : Nat) (cache : List AltSvcEntry),
    o1 ≠ o2 → activeFor o2 now (clearOrigin o1 cache) = activeFor o2 now cache)

end Autoprize
