namespace Autoprize

structure PNCounter where
  pos : Nat → Nat
  neg : Nat → Nat

def mergePN (a b : PNCounter) : PNCounter :=
  ⟨fun r => Nat.max (a.pos r) (b.pos r), fun r => Nat.max (a.neg r) (b.neg r)⟩

def Statement : Prop :=
  (∀ a b r, (mergePN a b).pos r = (mergePN b a).pos r ∧ (mergePN a b).neg r = (mergePN b a).neg r) ∧
  (∀ a b c r,
    (mergePN (mergePN a b) c).pos r = (mergePN a (mergePN b c)).pos r ∧
    (mergePN (mergePN a b) c).neg r = (mergePN a (mergePN b c)).neg r) ∧
  (∀ a r, (mergePN a a).pos r = a.pos r ∧ (mergePN a a).neg r = a.neg r)

end Autoprize