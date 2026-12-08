namespace Autoprize

def addApproval (officer : Nat) (approvals : List Nat) : List Nat :=
  if officer ∈ approvals then approvals else officer :: approvals

def revokeApproval (officer : Nat) (approvals : List Nat) : List Nat :=
  approvals.filter (fun o => o != officer)

def hasQuorum (m : Nat) (approvals : List Nat) : Prop :=
  m ≤ approvals.length

def Statement : Prop :=
  ∀ (m officer : Nat) (approvals : List Nat),
    2 ≤ m →
    ¬ hasQuorum m (addApproval officer (addApproval officer [])) ∧
    (approvals.length = m → officer ∈ approvals →
      ¬ hasQuorum m (revokeApproval officer approvals))

end Autoprize