import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 28 de febrer del 2001, de tallers de reparació de vehicles automòbils (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20010228E» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [], false, true⟩,
    ⟨44040192000, [], false, true⟩,
    ⟨46137344000, [], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [], false, true⟩,
    ⟨52428800000, [], false, true⟩,
    ⟨54525952000, [], false, true⟩,
    ⟨56623104000, [], false, true⟩]
  citas := [
    ⟨0, 8388608000, some 2, true⟩,
    ⟨1, 8388608000, none, false⟩,
    ⟨2, 8388608000, some 1, false⟩,
    ⟨12, 23068672000, none, false⟩,
    ⟨3, 25165824000, some 2, false⟩,
    ⟨4, 25165824000, none, false⟩,
    ⟨5, 25165824000, none, false⟩,
    ⟨9, 27262976000, some 1, false⟩,
    ⟨6, 33554432000, none, true⟩,
    ⟨7, 37748736000, none, true⟩,
    ⟨10, 37748736000, none, false⟩,
    ⟨11, 39845888000, none, false⟩,
    ⟨8, 41943040000, none, true⟩,
    ⟨13, 50331648000, none, false⟩,
    ⟨14, 52428800000, none, false⟩]

/-- Reglament, del 28 de febrer del 2001, de tallers de reparació de vehicles automòbils (Text refós sense caràcter oficial)

15 remisiones internas, 0 no resuelven. -/
theorem «R20010228E».remisiones : bienFormada «R20010228E» = true ∧ fallos «R20010228E» = [] := by
  decide +kernel

end AdLaw.Normas
