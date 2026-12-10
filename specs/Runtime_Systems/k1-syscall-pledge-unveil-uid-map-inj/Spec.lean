namespace Autoprize

def PK1SyscallPledgeUnveil7MapUid (hostBase innerUid : Nat) : Nat := hostBase + innerUid

def Statement : Prop :=
  ∀ base u1 u2 : Nat, PK1SyscallPledgeUnveil7MapUid base u1 = PK1SyscallPledgeUnveil7MapUid base u2 → u1 = u2

end Autoprize
