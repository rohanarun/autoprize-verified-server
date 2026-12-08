namespace Autoprize

def minEpoch : List Nat → Nat → Nat
  | [], fallback => fallback
  | e :: es, fallback => Nat.min e (minEpoch es fallback)

def SafeToFree (retireEpoch globalEpoch : Nat) (activeReaders : List Nat) : Prop :=
  retireEpoch < minEpoch activeReaders globalEpoch

def Statement : Prop :=
  ∀ (retireEpoch globalEpoch : Nat) (activeReaders : List Nat) (r : Nat),
    SafeToFree retireEpoch globalEpoch activeReaders →
    r ∈ activeReaders →
    retireEpoch < r

end Autoprize