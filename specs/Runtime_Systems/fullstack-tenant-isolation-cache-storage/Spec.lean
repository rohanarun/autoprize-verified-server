namespace Autoprize

structure CacheEntry where
  tenantId : Nat
  pathId   : Nat
  val      : Nat
  deriving DecidableEq

def putCache (t p v : Nat) (c : List CacheEntry) : List CacheEntry :=
  { tenantId := t, pathId := p, val := v } :: c

def getCache (t p : Nat) : List CacheEntry -> Option Nat
  | [] => none
  | e :: rest =>
      if e.tenantId = t && e.pathId = p then some e.val
      else getCache t p rest

def Statement : Prop :=
  ∀ (tA tB pA pB v : Nat) (c : List CacheEntry),
    tA ≠ tB ->
    getCache tB pB (putCache tA pA v c) = getCache tB pB c

end Autoprize
