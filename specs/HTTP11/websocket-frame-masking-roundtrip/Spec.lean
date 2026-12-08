namespace Autoprize

def maskKeyAt (k0 k1 k2 k3 : UInt8) (i : Nat) : UInt8 :=
  match i % 4 with
  | 0 => k0
  | 1 => k1
  | 2 => k2
  | _ => k3

def maskAux (k0 k1 k2 k3 : UInt8) : Nat -> List UInt8 -> List UInt8
  | _, [] => []
  | i, b :: bs => (b ^^^ maskKeyAt k0 k1 k2 k3 i) :: maskAux k0 k1 k2 k3 (i + 1) bs

def maskPayload (k0 k1 k2 k3 : UInt8) (payload : List UInt8) : List UInt8 :=
  maskAux k0 k1 k2 k3 0 payload

/-- RFC 6455 §5.3 WebSocket Masking Involution & Length Preservation. -/
def Statement : Prop :=
  ∀ (k0 k1 k2 k3 : UInt8) (payload : List UInt8),
    (maskPayload k0 k1 k2 k3 payload).length = payload.length ∧
    maskPayload k0 k1 k2 k3 (maskPayload k0 k1 k2 k3 payload) = payload

end Autoprize
