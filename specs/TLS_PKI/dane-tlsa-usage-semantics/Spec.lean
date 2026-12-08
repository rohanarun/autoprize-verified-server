namespace Autoprize

inductive TLSAUsage where
  | pkixTA
  | pkixEE
  | daneTA
  | daneEE
  deriving DecidableEq, Repr

def tlsaAccepts (u : TLSAUsage) (pkixOk taPinMatch eePinMatch : Bool) : Bool :=
  match u with
  | TLSAUsage.pkixTA => pkixOk && taPinMatch
  | TLSAUsage.pkixEE => pkixOk && eePinMatch
  | TLSAUsage.daneTA => taPinMatch
  | TLSAUsage.daneEE => eePinMatch

def Statement : Prop :=
  (∀ (ta ee : Bool), tlsaAccepts TLSAUsage.pkixTA false ta ee = false) ∧
  (∀ (ta ee : Bool), tlsaAccepts TLSAUsage.pkixEE false ta ee = false) ∧
  (∀ (pkix ta : Bool), tlsaAccepts TLSAUsage.daneEE pkix ta true = true) ∧
  (∀ (u : TLSAUsage) (pkix ta ee : Bool),
    tlsaAccepts u pkix ta ee = true → ta = true ∨ ee = true)

end Autoprize
