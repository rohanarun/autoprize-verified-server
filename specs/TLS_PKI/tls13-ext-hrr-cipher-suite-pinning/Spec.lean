namespace Autoprize

structure PinState where
  hrrCipher : Option Nat
  negotiatedCipher : Option Nat

inductive PinStep : PinState → PinState → Prop where
  | recvHrr (s : PinState) (cs : Nat) (h1 : s.hrrCipher = none) (h2 : s.negotiatedCipher = none) :
      PinStep s { hrrCipher := some cs, negotiatedCipher := none }
  | recvShDirect (s : PinState) (cs : Nat) (h1 : s.hrrCipher = none) (h2 : s.negotiatedCipher = none) :
      PinStep s { hrrCipher := none, negotiatedCipher := some cs }
  | recvShAfterHrr (s : PinState) (cs : Nat) (h1 : s.hrrCipher = some cs) (h2 : s.negotiatedCipher = none) :
      PinStep s { hrrCipher := some cs, negotiatedCipher := some cs }

inductive PinReach : PinState → Prop where
  | init : PinReach { hrrCipher := none, negotiatedCipher := none }
  | step {s1 s2} : PinReach s1 → PinStep s1 s2 → PinReach s2

def Statement : Prop :=
  ∀ (s : PinState) (c1 c2 : Nat),
    PinReach s →
    s.hrrCipher = some c1 →
    s.negotiatedCipher = some c2 →
    c1 = c2

end Autoprize