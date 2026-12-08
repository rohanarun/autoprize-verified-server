namespace Autoprize

inductive SlotStatus where
  | active
  | suspended
  | zeroized
deriving DecidableEq

structure KeySlot where
  status : SlotStatus
  material : List UInt8

inductive SlotStep : KeySlot → KeySlot → Prop where
  | suspend (s : KeySlot) (h : s.status = .active) :
      SlotStep s { status := .suspended, material := s.material }
  | resume (s : KeySlot) (h : s.status = .suspended) :
      SlotStep s { status := .active, material := s.material }
  | zeroize (s : KeySlot) :
      SlotStep s { status := .zeroized, material := List.replicate s.material.length 0 }

inductive SlotReach (init : KeySlot) : KeySlot → Prop where
  | start : SlotReach init init
  | step {s1 s2} : SlotReach init s1 → SlotStep s1 s2 → SlotReach init s2

def Statement : Prop :=
  ∀ (s0 s1 s2 : KeySlot),
    SlotStep s0 s1 →
    s1.status = .zeroized →
    SlotReach s1 s2 →
    s2.status = .zeroized ∧ (∀ b ∈ s2.material, b = 0)

end Autoprize