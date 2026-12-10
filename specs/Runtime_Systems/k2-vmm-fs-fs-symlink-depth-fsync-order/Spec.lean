namespace Autoprize

def PK2VmmFsFsSymlinkDepth4CanPublish (dataLsn durableLsn : Nat) : Bool := decide (dataLsn ≤ durableLsn)

def Statement : Prop :=
  ∀ d f1 f2 : Nat, PK2VmmFsFsSymlinkDepth4CanPublish d f1 = true → f1 ≤ f2 → PK2VmmFsFsSymlinkDepth4CanPublish d f2 = true

end Autoprize
