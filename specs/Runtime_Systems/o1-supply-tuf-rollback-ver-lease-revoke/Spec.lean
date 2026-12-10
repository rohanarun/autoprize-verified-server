namespace Autoprize

def PO1SupplyTufRollbackVer6LeaseActive (now issued ttl : Nat) : Bool := decide (now ≤ issued + ttl)

def Statement : Prop :=
  ∀ now iss ttl : Nat, iss + ttl < now → PO1SupplyTufRollbackVer6LeaseActive now iss ttl = false

end Autoprize
