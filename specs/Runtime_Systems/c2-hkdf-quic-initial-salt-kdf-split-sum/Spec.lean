namespace Autoprize

def PQuicInitialSalt9BlockSize (kLen ivLen hpLen : Nat) : Nat := kLen + ivLen + hpLen

def Statement : Prop :=
  ∀ kLen ivLen hpLen total : Nat,
    PQuicInitialSalt9BlockSize kLen ivLen hpLen ≤ total →
    kLen ≤ total ∧ kLen + ivLen ≤ total ∧ kLen + ivLen + hpLen ≤ total

end Autoprize
