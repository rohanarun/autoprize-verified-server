namespace Autoprize

structure Block where
  base : Nat
  size : Nat

def Disjoint (a b : Block) : Prop :=
  a.base + a.size ≤ b.base ∨ b.base + b.size ≤ a.base

def PairwiseDisjoint : List Block → Prop
  | [] => True
  | b :: rest => (∀ c, c ∈ rest → Disjoint b c) ∧ PairwiseDisjoint rest

structure ArenaState where
  cap : Nat
  offset : Nat
  blocks : List Block

inductive ArenaStep : ArenaState → ArenaState → Prop
  | alloc (s : ArenaState) (sz : Nat) (hPos : sz > 0) (hFit : s.offset + sz ≤ s.cap) :
      ArenaStep s ⟨s.cap, s.offset + sz, ⟨s.offset, sz⟩ :: s.blocks⟩

inductive ArenaReach : ArenaState → ArenaState → Prop
  | refl (s : ArenaState) : ArenaReach s s
  | step {s1 s2 s3 : ArenaState} : ArenaReach s1 s2 → ArenaStep s2 s3 → ArenaReach s1 s3

def Statement : Prop :=
  ∀ (cap : Nat) (s : ArenaState),
    ArenaReach ⟨cap, 0, []⟩ s →
    s.offset ≤ cap ∧
    (∀ b, b ∈ s.blocks → b.base + b.size ≤ s.offset) ∧
    PairwiseDisjoint s.blocks

end Autoprize