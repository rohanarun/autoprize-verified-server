namespace Autoprize

structure KeyRing where
  prevKey : Nat
  currKey : Nat
  nextKey : Nat
  deriving DecidableEq, Repr

inductive RingStep : KeyRing → KeyRing → Prop where
  | installNext (r : KeyRing) (k : Nat) (hEmpty : r.nextKey = 0) (hFresh : r.currKey < k) :
      RingStep r { r with nextKey := k }
  | promoteNext (r : KeyRing) (hHas : 0 < r.nextKey) :
      RingStep r { prevKey := r.currKey, currKey := r.nextKey, nextKey := 0 }
  | zeroizePrev (r : KeyRing) :
      RingStep r { r with prevKey := 0 }

inductive RingReach : KeyRing → KeyRing → Prop where
  | refl (r : KeyRing) : RingReach r r
  | step {r1 r2 r3 : KeyRing} : RingStep r1 r2 → RingReach r2 r3 → RingReach r1 r3

def Statement : Prop :=
  ∀ r : KeyRing,
    RingReach { prevKey := 0, currKey := 0, nextKey := 0 } r →
    r.prevKey ≤ r.currKey ∧ (0 < r.nextKey → r.currKey < r.nextKey)

end Autoprize