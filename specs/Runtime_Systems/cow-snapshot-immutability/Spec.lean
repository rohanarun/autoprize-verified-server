namespace Autoprize

structure State where
  nextBlock : Nat
  blocks    : Nat -> Nat           -- physicalBlock -> value
  liveMap   : Nat -> Option Nat    -- logicalPage -> physicalBlock
  snaps     : List (Nat -> Option Nat)

def initState : State :=
  { nextBlock := 0, blocks := fun _ => 0, liveMap := fun _ => none, snaps := [] }

def readMap (blocks : Nat -> Nat) (m : Nat -> Option Nat) (pg : Nat) : Option Nat :=
  match m pg with
  | none => none
  | some blk => some (blocks blk)

inductive Step : State -> State -> Prop where
  | cowWrite (s : State) (pg val : Nat) :
      Step s
        { nextBlock := s.nextBlock + 1
          blocks    := fun b => if b = s.nextBlock then val else s.blocks b
          liveMap   := fun p => if p = pg then some s.nextBlock else s.liveMap p
          snaps     := s.snaps }
  | takeSnap (s : State) :
      Step s { s with snaps := s.liveMap :: s.snaps }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

inductive MultiStep : State -> State -> Prop where
  | refl (s : State) : MultiStep s s
  | step {a b c : State} : Step a b -> MultiStep b c -> MultiStep a c

def Statement : Prop :=
  ∀ s s', Reachable s -> MultiStep s s' ->
    ∀ snap ∈ s.snaps, ∀ pg,
      readMap s'.blocks snap pg = readMap s.blocks snap pg

end Autoprize
