namespace Autoprize

def kPacketThreshold : Nat := 3

def isPacketLost (largestAcked pn : Nat) : Bool :=
  decide (pn + kPacketThreshold ≤ largestAcked)

def declaredLost (largestAcked : Nat) (inFlight : List Nat) : List Nat :=
  inFlight.filter (isPacketLost largestAcked)

def Statement : Prop :=
  ∀ (inFlight : List Nat) (a1 a2 : Nat),
    a1 ≤ a2 →
    (∀ pn : Nat, pn ∈ declaredLost a1 inFlight → pn ∈ declaredLost a2 inFlight) ∧
    (declaredLost a1 inFlight).length ≤ (declaredLost a2 inFlight).length ∧
    (declaredLost a2 inFlight).length ≤ inFlight.length

end Autoprize