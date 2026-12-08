namespace Autoprize

structure Frame where
  pageId   : Nat
  pinCount : Nat
  dirty    : Bool
  deriving DecidableEq

structure State where
  frames  : Nat -> Option Frame
  evicted : List Frame

def initState : State :=
  { frames := fun _ => none, evicted := [] }

inductive Step : State -> State -> Prop where
  | loadPage (s : State) (slot pid : Nat)
      (hEmpty : s.frames slot = none) :
      Step s { s with frames := fun i => if i = slot then some { pageId := pid, pinCount := 1, dirty := false } else s.frames i }
  | pinPage (s : State) (slot : Nat) (f : Frame)
      (hCur : s.frames slot = some f) :
      Step s { s with frames := fun i => if i = slot then some { f with pinCount := f.pinCount + 1 } else s.frames i }
  | unpinPage (s : State) (slot : Nat) (f : Frame)
      (hCur : s.frames slot = some f)
      (hPos : f.pinCount ≥ 1) :
      Step s { s with frames := fun i => if i = slot then some { f with pinCount := f.pinCount - 1 } else s.frames i }
  | markDirty (s : State) (slot : Nat) (f : Frame)
      (hCur : s.frames slot = some f)
      (hPinned : f.pinCount ≥ 1) :
      Step s { s with frames := fun i => if i = slot then some { f with dirty := true } else s.frames i }
  | flushFrame (s : State) (slot : Nat) (f : Frame)
      (hCur : s.frames slot = some f) :
      Step s { s with frames := fun i => if i = slot then some { f with dirty := false } else s.frames i }
  | evictFrame (s : State) (slot : Nat) (f : Frame)
      (hCur : s.frames slot = some f)
      (hUnpinned : f.pinCount = 0)
      (hClean : f.dirty = false) :
      Step s { frames := fun i => if i = slot then none else s.frames i, evicted := f :: s.evicted }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s -> ∀ f ∈ s.evicted, f.pinCount = 0 ∧ f.dirty = false

end Autoprize
