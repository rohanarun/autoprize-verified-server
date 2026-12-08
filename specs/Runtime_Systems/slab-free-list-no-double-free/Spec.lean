namespace Autoprize

structure CheckedSlab where
  freeList : List Nat
  inUse : Nat → Bool

def NoDup : List Nat → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ NoDup xs

def SlabSafe (s : CheckedSlab) : Prop :=
  NoDup s.freeList ∧ ∀ idx, idx ∈ s.freeList → s.inUse idx = false

inductive CheckedStep : CheckedSlab → CheckedSlab → Prop
  | alloc (idx : Nat) (rest : List Nat) (u : Nat → Bool) :
      CheckedStep ⟨idx :: rest, u⟩ ⟨rest, fun i => if i == idx then true else u i⟩
  | dealloc (s : CheckedSlab) (idx : Nat) (hUsed : s.inUse idx = true) :
      CheckedStep s ⟨idx :: s.freeList, fun i => if i == idx then false else s.inUse i⟩

inductive CheckedReach : CheckedSlab → CheckedSlab → Prop
  | refl (s : CheckedSlab) : CheckedReach s s
  | step {s1 s2 s3 : CheckedSlab} : CheckedReach s1 s2 → CheckedStep s2 s3 → CheckedReach s1 s3

def Statement : Prop :=
  ∀ (s0 s : CheckedSlab),
    SlabSafe s0 →
    CheckedReach s0 s →
    SlabSafe s

end Autoprize