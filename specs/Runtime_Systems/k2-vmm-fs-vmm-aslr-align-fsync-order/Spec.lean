namespace Autoprize

def PK2VmmFsVmmAslrAlign4CanPublish (dataLsn durableLsn : Nat) : Bool := decide (dataLsn ≤ durableLsn)

def Statement : Prop :=
  ∀ d f1 f2 : Nat, PK2VmmFsVmmAslrAlign4CanPublish d f1 = true → f1 ≤ f2 → PK2VmmFsVmmAslrAlign4CanPublish d f2 = true

end Autoprize
