namespace Autoprize

def PQuicKeyUpdate9BlockSize (kLen ivLen hpLen : Nat) : Nat := kLen + ivLen + hpLen

def Statement : Prop :=
  ∀ kLen ivLen hpLen total : Nat,
    PQuicKeyUpdate9BlockSize kLen ivLen hpLen ≤ total →
    kLen ≤ total ∧ kLen + ivLen ≤ total ∧ kLen + ivLen + hpLen ≤ total

end Autoprize
