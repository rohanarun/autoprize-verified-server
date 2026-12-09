namespace Autoprize

def PDtls13FlightRetrans3Forward (ttl : Nat) : Option Nat :=
  if ttl > 1 then some (ttl - 1) else none

def Statement : Prop :=
  ∀ t t' : Nat, PDtls13FlightRetrans3Forward t = some t' → t' < t ∧ 0 < t'

end Autoprize
