namespace Autoprize

inductive SlotPhase where
  | empty
  | inFlight
  | done (resp : Nat)
  deriving DecidableEq

inductive SlotEvent where
  | acquire
  | commit (resp : Nat)
  | abort

structure SlotState where
  phase          : SlotPhase
  committedCount : Nat

def stepSlot (s : SlotState) : SlotEvent -> SlotState
  | .acquire =>
      match s.phase with
      | .empty => { s with phase := .inFlight }
      | _ => s
  | .commit r =>
      match s.phase with
      | .inFlight => { phase := .done r, committedCount := s.committedCount + 1 }
      | _ => s
  | .abort =>
      match s.phase with
      | .inFlight => { s with phase := .empty }
      | _ => s

def runSlot (evs : List SlotEvent) (s : SlotState) : SlotState :=
  evs.foldl stepSlot s

def Statement : Prop :=
  (∀ (evs : List SlotEvent),
    let sf := runSlot evs { phase := .empty, committedCount := 0 }
    sf.committedCount ≤ 1 ∧ (sf.committedCount = 1 -> ∃ r, sf.phase = .done r)) ∧
  (∀ (r : Nat) (c : Nat) (evs : List SlotEvent),
    runSlot evs { phase := .done r, committedCount := c } = { phase := .done r, committedCount := c })

end Autoprize
