namespace Autoprize

structure KeyState where
  keyGen : Nat
  phaseBit : Bool
  nextPn : Nat
  minPnForGen : Nat
  deriving DecidableEq, Repr

inductive KeyStep : KeyState → KeyState → Prop where
  | sendPacket (s : KeyState) :
      KeyStep s { s with nextPn := s.nextPn + 1 }
  | rotateKey (s : KeyState) (h : s.minPnForGen < s.nextPn) :
      KeyStep s {
        keyGen := s.keyGen + 1
        phaseBit := !s.phaseBit
        nextPn := s.nextPn
        minPnForGen := s.nextPn
      }

inductive KeyReach : KeyState → KeyState → Prop where
  | refl (s : KeyState) : KeyReach s s
  | step {s1 s2 s3 : KeyState} : KeyStep s1 s2 → KeyReach s2 s3 → KeyReach s1 s3

def Statement : Prop :=
  ∀ s : KeyState,
    KeyReach { keyGen := 0, phaseBit := false, nextPn := 0, minPnForGen := 0 } s →
    s.minPnForGen ≤ s.nextPn ∧
    s.phaseBit = (s.keyGen % 2 == 1) ∧
    s.keyGen ≤ s.nextPn

end Autoprize