namespace Autoprize

def PE2eIngressTlsH27Forward (hasConflict bodyLen : Nat) : Option Nat :=
  if hasConflict = 0 then some bodyLen else none

def Statement : Prop :=
  ∀ c b out : Nat, PE2eIngressTlsH27Forward c b = some out → c = 0 ∧ out = b

end Autoprize
