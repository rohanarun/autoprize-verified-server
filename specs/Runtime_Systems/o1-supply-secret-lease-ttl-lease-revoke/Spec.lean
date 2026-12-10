namespace Autoprize

def PO1SupplySecretLeaseTtl6LeaseActive (now issued ttl : Nat) : Bool := decide (now ≤ issued + ttl)

def Statement : Prop :=
  ∀ now iss ttl : Nat, iss + ttl < now → PO1SupplySecretLeaseTtl6LeaseActive now iss ttl = false

end Autoprize
