namespace Autoprize

inductive AlpnProto where
  | h2
  | http11
  deriving DecidableEq

structure AlpnConn where
  negotiated : AlpnProto
  accepted   : List AlpnProto

def stepFrame (c : AlpnConn) (frameProto : AlpnProto) : AlpnConn :=
  if frameProto = c.negotiated then
    { c with accepted := frameProto :: c.accepted }
  else
    c

def runFrames (p : AlpnProto) (frames : List AlpnProto) : AlpnConn :=
  frames.foldl stepFrame { negotiated := p, accepted := [] }

def Statement : Prop :=
  ∀ (p : AlpnProto) (frames : List AlpnProto),
    let cf := runFrames p frames
    cf.negotiated = p ∧
    ∀ f, f ∈ cf.accepted -> f = p

end Autoprize
