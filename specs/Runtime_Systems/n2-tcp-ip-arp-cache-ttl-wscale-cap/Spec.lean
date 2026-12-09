namespace Autoprize

def PArpCacheTtl9SafeShift (sh : Nat) : Nat := min sh 300

def Statement : Prop :=
  ∀ sh : Nat, PArpCacheTtl9SafeShift sh ≤ 300 ∧ PArpCacheTtl9SafeShift sh ≤ sh

end Autoprize
