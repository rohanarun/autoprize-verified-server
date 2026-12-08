namespace Autoprize

structure ORSet where
  adds : Nat → Nat → Bool
  rems : Nat → Nat → Bool

def orMerge (a b : ORSet) : ORSet :=
  ⟨fun e t => a.adds e t || b.adds e t, fun e t => a.rems e t || b.rems e t⟩

def orAdd (s : ORSet) (e tag : Nat) : ORSet :=
  ⟨fun x t => if x == e && t == tag then true else s.adds x t, s.rems⟩

def orRemove (s : ORSet) (e : Nat) : ORSet :=
  ⟨s.adds, fun x t => if x == e && s.adds x t then true else s.rems x t⟩

def orContains (s : ORSet) (e : Nat) : Prop :=
  ∃ tag, s.adds e tag = true ∧ s.rems e tag = false

def Statement : Prop :=
  ∀ (base : ORSet) (e freshTag : Nat),
    base.adds e freshTag = false →
    base.rems e freshTag = false →
    orContains (orMerge (orAdd base e freshTag) (orRemove base e)) e

end Autoprize