namespace Autoprize

def GSet := Nat → Bool

def mergeGSet (a b : GSet) : GSet :=
  fun x => a x || b x

def Statement : Prop :=
  (∀ a b x, mergeGSet a b x = mergeGSet b a x) ∧
  (∀ a b c x, mergeGSet (mergeGSet a b) c x = mergeGSet a (mergeGSet b c) x) ∧
  (∀ a x, mergeGSet a a x = a x) ∧
  (∀ a b x, a x = true → mergeGSet a b x = true)

end Autoprize