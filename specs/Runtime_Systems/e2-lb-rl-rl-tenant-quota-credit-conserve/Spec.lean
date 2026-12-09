namespace Autoprize

structure PRlTenantQuota0Flow where
  sent : Nat
  rem : Nat

def PRlTenantQuota0Send (f : PRlTenantQuota0Flow) (n : Nat) : PRlTenantQuota0Flow :=
  let take := min f.rem n
  { sent := f.sent + take, rem := f.rem - take }

def Statement : Prop :=
  ∀ f : PRlTenantQuota0Flow, ∀ n : Nat,
    (PRlTenantQuota0Send f n).sent + (PRlTenantQuota0Send f n).rem = f.sent + f.rem

end Autoprize
