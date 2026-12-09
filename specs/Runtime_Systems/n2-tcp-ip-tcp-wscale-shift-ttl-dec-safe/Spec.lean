namespace Autoprize

def PTcpWscaleShift3Forward (ttl : Nat) : Option Nat :=
  if ttl > 1 then some (ttl - 1) else none

def Statement : Prop :=
  ∀ t t' : Nat, PTcpWscaleShift3Forward t = some t' → t' < t ∧ 0 < t'

end Autoprize
