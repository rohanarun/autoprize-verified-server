namespace Autoprize

def PPiiRedactScrub0Append (lsn recLen : Nat) : Nat := lsn + recLen

def Statement : Prop :=
  ∀ lsn r1 r2 : Nat, 0 < r1 → 0 < r2 →
    lsn < PPiiRedactScrub0Append lsn r1 ∧
    PPiiRedactScrub0Append lsn r1 < PPiiRedactScrub0Append (PPiiRedactScrub0Append lsn r1) r2

end Autoprize
