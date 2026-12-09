namespace Autoprize

def PE2eXdpRlLb7Forward (hasConflict bodyLen : Nat) : Option Nat :=
  if hasConflict = 0 then some bodyLen else none

def Statement : Prop :=
  ∀ c b out : Nat, PE2eXdpRlLb7Forward c b = some out → c = 0 ∧ out = b

end Autoprize
