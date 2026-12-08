namespace Autoprize

def isBodyless (isHead : Bool) (status : Nat) : Bool :=
  isHead || (decide (100 <= status) && decide (status < 200)) || (status == 204) || (status == 304)

def effectiveBodyLen (isHead : Bool) (status : Nat) (declaredLen : Nat) : Nat :=
  if isBodyless isHead status then 0 else declaredLen

def Statement : Prop :=
  (∀ (status len : Nat), effectiveBodyLen true status len = 0) ∧
  (∀ (isHead : Bool) (status len : Nat), 100 <= status → status < 200 → effectiveBodyLen isHead status len = 0) ∧
  (∀ (isHead : Bool) (len : Nat), effectiveBodyLen isHead 204 len = 0 ∧ effectiveBodyLen isHead 304 len = 0) ∧
  (∀ (len : Nat), effectiveBodyLen false 200 len = len)

end Autoprize
