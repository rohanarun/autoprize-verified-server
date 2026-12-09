namespace Autoprize

def PProxyConnPoolCap6Event (active cap : Nat) (isOpen : Bool) : Nat :=
  if isOpen then (if active < cap then active + 1 else active)
  else active - 1

def Statement : Prop :=
  ∀ active cap : Nat, ∀ isOpen : Bool,
    active ≤ cap → PProxyConnPoolCap6Event active cap isOpen ≤ cap

end Autoprize
