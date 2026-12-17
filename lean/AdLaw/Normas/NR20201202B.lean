import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 2 de desembre del 2020, referent al sacrifici d’animals, la captura i els controls especials de la població d’una espècie animal o bé d’un individu d’una espècie animal que hagi esdevingut perjudicial (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20201202B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4], false, true⟩,
    ⟨39845888000, [], false, true⟩,
    ⟨41943040000, [1, 2, 3], false, true⟩,
    ⟨44040192000, [1, 2, 3], false, true⟩,
    ⟨46137344000, [1, 2], false, true⟩,
    ⟨48234496000, [], false, true⟩,
    ⟨50331648000, [], false, true⟩]
  citas := [
    ⟨11, 2097152000, some 1, false⟩,
    ⟨5, 6291456000, none, true⟩,
    ⟨6, 6291456000, none, true⟩,
    ⟨0, 14680064000, none, true⟩,
    ⟨3, 20971520000, none, false⟩,
    ⟨4, 20971520000, none, false⟩,
    ⟨1, 27262976000, some 1, true⟩,
    ⟨2, 27262976000, some 2, true⟩,
    ⟨7, 35651584000, some 3, false⟩,
    ⟨8, 35651584000, some 4, false⟩,
    ⟨9, 35651584000, some 5, false⟩,
    ⟨10, 37748736000, some 4, false⟩,
    ⟨12, 48234496000, none, false⟩]

/-- Reglament, del 2 de desembre del 2020, referent al sacrifici d’animals, la captura i els controls especials de la població d’una espècie animal o bé d’un individu d’una espècie animal que hagi esdevingut perjudicial

13 remisiones internas, 0 no resuelven. -/
theorem «R20201202B».remisiones : bienFormada «R20201202B» = true ∧ fallos «R20201202B» = [] := by
  decide +kernel

end AdLaw.Normas
