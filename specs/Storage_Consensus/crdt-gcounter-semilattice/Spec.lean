namespace Autoprize

def GCounter := Nat → Nat

def mergeGC (a b : GCounter) : GCounter :=
  fun r => Nat.max (a r) (b r)

def Statement : Prop :=
  (∀ a b r, mergeGC a b r = mergeGC b a r) ∧
  (∀ a b c r, mergeGC (mergeGC a b) c r = mergeGC a (mergeGC b c) r) ∧
  (∀ a r, mergeGC a a r = a r)

end Autoprize