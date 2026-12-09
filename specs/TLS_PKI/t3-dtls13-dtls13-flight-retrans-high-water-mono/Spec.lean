namespace Autoprize

def PDtls13FlightRetrans1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PDtls13FlightRetrans1Advance (PDtls13FlightRetrans1Advance h s1) s2 ∧
    s1 ≤ PDtls13FlightRetrans1Advance (PDtls13FlightRetrans1Advance h s1) s2 ∧
    s2 ≤ PDtls13FlightRetrans1Advance (PDtls13FlightRetrans1Advance h s1) s2

end Autoprize
