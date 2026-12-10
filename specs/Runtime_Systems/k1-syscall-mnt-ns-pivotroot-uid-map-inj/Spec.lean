namespace Autoprize

def PK1SyscallMntNsPivotroot7MapUid (hostBase innerUid : Nat) : Nat := hostBase + innerUid

def Statement : Prop :=
  ∀ base u1 u2 : Nat, PK1SyscallMntNsPivotroot7MapUid base u1 = PK1SyscallMntNsPivotroot7MapUid base u2 → u1 = u2

end Autoprize
