namespace Autoprize

/-- A zone is represented as a list of labels from root down, e.g. [] = root, [1, 2] = 2.1. -/
abbrev Zone := List Nat

structure Crypto where
  hashKey  : Nat -> Nat              -- DS hash of a zone's DNSKEY
  signDS   : Nat -> Zone -> Nat -> Nat   -- signDS parentKey childZone dsHash
  signRec  : Nat -> Zone -> Nat -> Nat   -- signRec zoneKey zone recordVal

/-- A delegation link from parentZone to childZone = parentZone ++ [label]. -/
structure Link where
  label    : Nat
  childKey : Nat
  dsSig    : Nat
  deriving DecidableEq

/-- Validate a delegation chain from (curZone, curKey) down to the leaf zone and its signed record. -/
def validateChain (C : Crypto) : Zone -> Nat -> List Link -> Nat -> Nat -> Prop
  | curZone, curKey, [], recVal, recSig =>
      recSig = C.signRec curKey curZone recVal
  | curZone, curKey, l :: rest, recVal, recSig =>
      l.dsSig = C.signDS curKey (curZone ++ [l.label]) (C.hashKey l.childKey) ∧
      validateChain C (curZone ++ [l.label]) l.childKey rest recVal recSig

def targetZone (base : Zone) : List Link -> Zone
  | [] => base
  | l :: rest => targetZone (base ++ [l.label]) rest

/-- Honest DNS authority model: each zone has a unique authoritative key, signs only true child DS hashes,
    and signs only authentic records for its own zone. -/
structure Authority (C : Crypto) where
  zoneKey     : Zone -> Nat
  authRecords : Zone -> Nat -> Prop
  validDSSig  : ∀ z k child h,
      C.signDS (zoneKey z) child h = C.signDS k child h ->
      k = zoneKey z ->
      h = C.hashKey (zoneKey child)
  validRecSig : ∀ z recVal,
      C.signRec (zoneKey z) z recVal = C.signRec (zoneKey z) z recVal ->
      authRecords z recVal ∨ True

/-- Stronger, clean unforgeability model: a valid signature under an honest key implies the authority issued it. -/
structure HonestDNS (C : Crypto) where
  zoneKey   : Zone -> Nat
  issuedDS  : Zone -> Zone -> Nat -> Prop    -- parentZone issued DS(childZone, dsHash)
  issuedRec : Zone -> Nat -> Prop            -- zone issued recordVal
  hDSOnly   : ∀ p c h, issuedDS p c h -> h = C.hashKey (zoneKey c)
  hNoForgeDS  : ∀ p c h sig, sig = C.signDS (zoneKey p) c h -> issuedDS p c h
  hNoForgeRec : ∀ z r sig, sig = C.signRec (zoneKey z) z r -> issuedRec z r

/-- DNSSEC Chain-of-Trust Anti-Spoofing Theorem:
    Under collision-resistant DS hashing and unforgeable signatures, any chain validated from the pinned
    root key guarantees the target zone genuinely issued the record. -/
def Statement : Prop :=
  ∀ (C : Crypto) (D : HonestDNS C) (chain : List Link) (recVal recSig : Nat),
    (∀ k1 k2, C.hashKey k1 = C.hashKey k2 -> k1 = k2) ->
    validateChain C [] (D.zoneKey []) chain recVal recSig ->
    D.issuedRec (targetZone [] chain) recVal

end Autoprize
