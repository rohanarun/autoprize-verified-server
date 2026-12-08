namespace Autoprize

inductive CoordState where
  | init
  | committed
  | aborted
  deriving DecidableEq

inductive PartState where
  | working
  | prepared
  | committed
  | aborted
  deriving DecidableEq

structure TwoPCState where
  coord : CoordState
  parts : Nat → PartState

inductive TwoPCStep (n : Nat) : TwoPCState → TwoPCState → Prop
  | prepare (s : TwoPCState) (i : Nat) (h : s.parts i = PartState.working) :
      TwoPCStep n s ⟨s.coord, fun j => if j == i then PartState.prepared else s.parts j⟩
  | localAbort (s : TwoPCState) (i : Nat) (h : s.parts i = PartState.working) :
      TwoPCStep n s ⟨s.coord, fun j => if j == i then PartState.aborted else s.parts j⟩
  | coordCommit (s : TwoPCState)
      (hInit : s.coord = CoordState.init)
      (hAll : ∀ i, i < n → s.parts i = PartState.prepared) :
      TwoPCStep n s ⟨CoordState.committed, s.parts⟩
  | coordAbort (s : TwoPCState) (hInit : s.coord = CoordState.init) :
      TwoPCStep n s ⟨CoordState.aborted, s.parts⟩
  | partCommit (s : TwoPCState) (i : Nat)
      (hC : s.coord = CoordState.committed)
      (hP : s.parts i = PartState.prepared) :
      TwoPCStep n s ⟨s.coord, fun j => if j == i then PartState.committed else s.parts j⟩
  | partAbort (s : TwoPCState) (i : Nat)
      (hA : s.coord = CoordState.aborted) :
      TwoPCStep n s ⟨s.coord, fun j => if j == i then PartState.aborted else s.parts j⟩

inductive TwoPCReach (n : Nat) : TwoPCState → TwoPCState → Prop
  | refl (s : TwoPCState) : TwoPCReach n s s
  | step {s1 s2 s3 : TwoPCState} : TwoPCReach n s1 s2 → TwoPCStep n s2 s3 → TwoPCReach n s1 s3

def Statement : Prop :=
  ∀ (n : Nat) (s : TwoPCState) (i : Nat),
    i < n →
    TwoPCReach n ⟨CoordState.init, fun _ => PartState.working⟩ s →
    s.coord = CoordState.committed →
    s.parts i ≠ PartState.aborted

end Autoprize