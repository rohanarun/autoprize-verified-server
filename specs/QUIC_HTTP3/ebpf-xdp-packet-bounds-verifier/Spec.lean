namespace Autoprize

structure XdpBuf where
  data : Nat
  dataEnd : Nat
  deriving DecidableEq, Repr

def xdpCheckBounds (buf : XdpBuf) (off width : Nat) : Prop :=
  buf.data ≤ buf.dataEnd ∧ buf.data + off + width ≤ buf.dataEnd

def Statement : Prop :=
  ∀ (buf : XdpBuf) (off width i : Nat),
    xdpCheckBounds buf off width →
    i < width →
    buf.data ≤ buf.data + off + i ∧ buf.data + off + i < buf.dataEnd

end Autoprize