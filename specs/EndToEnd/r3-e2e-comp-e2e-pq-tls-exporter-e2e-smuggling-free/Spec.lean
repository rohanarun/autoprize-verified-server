namespace Autoprize

def PE2ePqTlsExporter7Forward (hasConflict bodyLen : Nat) : Option Nat :=
  if hasConflict = 0 then some bodyLen else none

def Statement : Prop :=
  ∀ c b out : Nat, PE2ePqTlsExporter7Forward c b = some out → c = 0 ∧ out = b

end Autoprize
