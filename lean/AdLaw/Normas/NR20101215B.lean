import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 15 de desembre del 2010, d’activitats arqueològiques i paleontològiques (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20101215B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4], false, true⟩,
    ⟨33554432000, [1, 2], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩,
    ⟨39845888000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, true⟩,
    ⟨1, 6291456000, none, true⟩,
    ⟨5, 6291456000, none, true⟩,
    ⟨4, 10485760000, none, false⟩,
    ⟨7, 10485760000, some 2, true⟩,
    ⟨8, 10485760000, some 3, true⟩,
    ⟨9, 10485760000, some 4, true⟩,
    ⟨10, 14680064000, some 4, true⟩,
    ⟨11, 14680064000, some 1, true⟩,
    ⟨12, 14680064000, some 2, true⟩,
    ⟨13, 14680064000, none, false⟩,
    ⟨6, 16777216000, none, true⟩,
    ⟨14, 20971520000, none, true⟩,
    ⟨2, 29360128000, none, true⟩,
    ⟨15, 29360128000, some 1, true⟩,
    ⟨3, 31457280000, none, true⟩]

/-- Reglament, del 15 de desembre del 2010, d’activitats arqueològiques i paleontològiques

16 remisiones internas, 0 no resuelven. -/
theorem «R20101215B».remisiones : bienFormada «R20101215B» = true ∧ fallos «R20101215B» = [] := by
  decide +kernel

end AdLaw.Normas
