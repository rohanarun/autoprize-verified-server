namespace Autoprize

inductive Role where
  | viewer
  | editor
  | admin
  | owner
  deriving DecidableEq

inductive Perm where
  | read
  | write
  | manageUsers
  | billing
  deriving DecidableEq

def roleRank : Role -> Nat
  | .viewer => 0
  | .editor => 1
  | .admin  => 2
  | .owner  => 3

def reqRank : Perm -> Nat
  | .read        => 0
  | .write       => 1
  | .manageUsers => 2
  | .billing     => 3

def hasPerm (r : Role) (p : Perm) : Bool :=
  decide (reqRank p ≤ roleRank r)

def Statement : Prop :=
  ∀ (r1 r2 : Role) (p : Perm),
    roleRank r1 ≤ roleRank r2 ->
    hasPerm r1 p = true ->
    hasPerm r2 p = true

end Autoprize
