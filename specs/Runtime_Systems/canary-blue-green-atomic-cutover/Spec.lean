namespace Autoprize

inductive Slot where
  | blue
  | green
  deriving DecidableEq, Repr

def otherSlot : Slot → Slot
  | .blue => .green
  | .green => .blue

structure BgState where
  active : Slot
  blueReady : Bool
  greenReady : Bool
  deriving DecidableEq, Repr

def slotReady (s : BgState) : Slot → Bool
  | .blue => s.blueReady
  | .green => s.greenReady

def slotTraffic (s : BgState) (sl : Slot) : Nat :=
  if s.active = sl then 100 else 0

inductive BgStep : BgState → BgState → Prop where
  | markStandbyReady (s : BgState) :
      BgStep s (match s.active with
        | .blue => { s with greenReady := true }
        | .green => { s with blueReady := true })
  | atomicCutover (s : BgState) (hReady : slotReady s (otherSlot s.active) = true) :
      BgStep s { s with active := otherSlot s.active }

inductive BgReach : BgState → BgState → Prop where
  | refl (s : BgState) : BgReach s s
  | step {s1 s2 s3 : BgState} : BgStep s1 s2 → BgReach s2 s3 → BgReach s1 s3

def Statement : Prop :=
  ∀ s : BgState,
    BgReach { active := .blue, blueReady := true, greenReady := false } s →
    slotReady s s.active = true ∧
    slotTraffic s .blue + slotTraffic s .green = 100 ∧
    slotTraffic s (otherSlot s.active) = 0

end Autoprize