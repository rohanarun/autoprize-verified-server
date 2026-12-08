namespace Autoprize

inductive DtlsTrafficClass where
  | plaintext
  | earlyData
  | handshake
  | appData
deriving DecidableEq

def classifyEpoch (e : Nat) : DtlsTrafficClass :=
  match e with
  | 0 => .plaintext
  | 1 => .earlyData
  | 2 => .handshake
  | _ => .appData

def Statement : Prop :=
  classifyEpoch 0 = .plaintext ∧
  (∀ e : Nat, classifyEpoch e = .appData ↔ 3 ≤ e) ∧
  (∀ e : Nat, classifyEpoch e = .appData → classifyEpoch (e + 1) = .appData) ∧
  (∀ e : Nat, classifyEpoch e = .plaintext → e = 0)

end Autoprize