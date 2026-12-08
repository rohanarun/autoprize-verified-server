namespace Autoprize

inductive CState where
  | M | E | S | I
  deriving DecidableEq

structure State (n : Nat) where
  mem   : Nat
  cSt   : Fin n -> CState
  cVal  : Fin n -> Nat

def initState (n initVal : Nat) : State n :=
  { mem := initVal, cSt := fun _ => .I, cVal := fun _ => initVal }

inductive Step (n : Nat) : State n -> State n -> Prop where
  | readExcl (s : State n) (i : Fin n)
      (hInv : ∀ j : Fin n, s.cSt j = .I) :
      Step n s
        { mem  := s.mem
          cSt  := fun j => if j = i then .E else .I
          cVal := fun j => if j = i then s.mem else s.cVal j }
  | readShareFromMem (s : State n) (i : Fin n)
      (hNoMod : ∀ j : Fin n, s.cSt j ≠ .M)
      (hInvI : s.cSt i = .I) :
      Step n s
        { mem  := s.mem
          cSt  := fun j => if j = i then .S else if s.cSt j = .E then .S else s.cSt j
          cVal := fun j => if j = i then s.mem else s.cVal j }
  | readShareFromMod (s : State n) (i m : Fin n)
      (hInvI : s.cSt i = .I)
      (hMod : s.cSt m = .M) :
      Step n s
        { mem  := s.cVal m
          cSt  := fun j => if j = i || j = m then .S else s.cSt j
          cVal := fun j => if j = i then s.cVal m else s.cVal j }
  | writeHit (s : State n) (i : Fin n) (v : Nat)
      (hOwner : s.cSt i = .M ∨ s.cSt i = .E) :
      Step n s
        { mem  := s.mem
          cSt  := fun j => if j = i then .M else s.cSt j
          cVal := fun j => if j = i then v else s.cVal j }
  | writeMiss (s : State n) (i : Fin n) (v : Nat) :
      Step n s
        { mem  := s.mem
          cSt  := fun j => if j = i then .M else .I
          cVal := fun j => if j = i then v else s.cVal j }
  | writeBack (s : State n) (i : Fin n)
      (hMod : s.cSt i = .M) :
      Step n s
        { mem  := s.cVal i
          cSt  := fun j => if j = i then .I else s.cSt j
          cVal := s.cVal }

inductive Reachable (n initVal : Nat) : State n -> Prop where
  | init : Reachable n initVal (initState n initVal)
  | step {s s' : State n} : Reachable n initVal s -> Step n s s' -> Reachable n initVal s'

/-- MESI Coherence Invariants:
    (1) SWMR: if core i is in M or E, every other core j != i is Invalid;
    (2) Data Value: every core in S or E holds the exact value currently in main memory. -/
def Statement : Prop :=
  ∀ (n initVal : Nat) (s : State n), Reachable n initVal s ->
    (∀ i j : Fin n, (s.cSt i = .M ∨ s.cSt i = .E) -> j ≠ i -> s.cSt j = .I) ∧
    (∀ i : Fin n, (s.cSt i = .S ∨ s.cSt i = .E) -> s.cVal i = s.mem)

end Autoprize
