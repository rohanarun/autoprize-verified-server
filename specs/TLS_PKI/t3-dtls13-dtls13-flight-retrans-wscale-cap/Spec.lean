namespace Autoprize

def PDtls13FlightRetrans9SafeShift (sh : Nat) : Nat := min sh 32

def Statement : Prop :=
  ∀ sh : Nat, PDtls13FlightRetrans9SafeShift sh ≤ 32 ∧ PDtls13FlightRetrans9SafeShift sh ≤ sh

end Autoprize
