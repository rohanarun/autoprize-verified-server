namespace Autoprize

def PK1SyscallRlimitNofile7MapUid (hostBase innerUid : Nat) : Nat := hostBase + innerUid

def Statement : Prop :=
  ∀ base u1 u2 : Nat, PK1SyscallRlimitNofile7MapUid base u1 = PK1SyscallRlimitNofile7MapUid base u2 → u1 = u2

end Autoprize
