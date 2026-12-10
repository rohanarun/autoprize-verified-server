namespace Autoprize

def PK1SyscallPidNsIsolation7MapUid (hostBase innerUid : Nat) : Nat := hostBase + innerUid

def Statement : Prop :=
  ∀ base u1 u2 : Nat, PK1SyscallPidNsIsolation7MapUid base u1 = PK1SyscallPidNsIsolation7MapUid base u2 → u1 = u2

end Autoprize
