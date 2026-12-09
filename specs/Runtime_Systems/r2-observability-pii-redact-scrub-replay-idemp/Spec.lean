namespace Autoprize

def PPiiRedactScrub3ApplyRec (cur recLsn : Nat) : Nat := max cur recLsn

def Statement : Prop :=
  ∀ cur recLsn : Nat,
    PPiiRedactScrub3ApplyRec (PPiiRedactScrub3ApplyRec cur recLsn) recLsn = PPiiRedactScrub3ApplyRec cur recLsn

end Autoprize
