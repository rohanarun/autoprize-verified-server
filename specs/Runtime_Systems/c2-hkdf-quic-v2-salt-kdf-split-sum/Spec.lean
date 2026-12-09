namespace Autoprize

def PQuicV2Salt9BlockSize (kLen ivLen hpLen : Nat) : Nat := kLen + ivLen + hpLen

def Statement : Prop :=
  ∀ kLen ivLen hpLen total : Nat,
    PQuicV2Salt9BlockSize kLen ivLen hpLen ≤ total →
    kLen ≤ total ∧ kLen + ivLen ≤ total ∧ kLen + ivLen + hpLen ≤ total

end Autoprize
