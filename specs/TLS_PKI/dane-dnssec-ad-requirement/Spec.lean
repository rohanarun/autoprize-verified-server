namespace Autoprize

inductive DNSSECStatus where
  | secure
  | insecure
  | bogus
  deriving DecidableEq, Repr

def daneDecision (dnssec : DNSSECStatus) (tlsaOk pkixOk : Bool) : Bool :=
  match dnssec with
  | DNSSECStatus.bogus => false
  | DNSSECStatus.secure => tlsaOk
  | DNSSECStatus.insecure => pkixOk

def Statement : Prop :=
  (∀ (t p : Bool), daneDecision DNSSECStatus.bogus t p = false) ∧
  (∀ (t1 t2 p : Bool), daneDecision DNSSECStatus.insecure t1 p = daneDecision DNSSECStatus.insecure t2 p) ∧
  (∀ (t p1 p2 : Bool), daneDecision DNSSECStatus.secure t p1 = daneDecision DNSSECStatus.secure t p2)

end Autoprize
