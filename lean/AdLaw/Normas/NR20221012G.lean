import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 12 d’octubre del 2022, de l’Esquema nacional de seguretat del Principat d’Andorra (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20221012G» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨33554432000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨35651584000, [1, 2], false, true⟩,
    ⟨37748736000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨3, 10485760000, none, false⟩,
    ⟨1, 12582912000, none, true⟩,
    ⟨4, 12582912000, none, true⟩,
    ⟨6, 12582912000, none, true⟩,
    ⟨2, 14680064000, none, true⟩,
    ⟨8, 14680064000, none, true⟩,
    ⟨10, 20971520000, none, true⟩,
    ⟨0, 25165824000, none, false⟩,
    ⟨5, 25165824000, none, true⟩,
    ⟨7, 25165824000, none, true⟩,
    ⟨13, 29360128000, none, true⟩,
    ⟨9, 31457280000, some 3, true⟩,
    ⟨11, 31457280000, some 3, false⟩,
    ⟨12, 33554432000, none, false⟩]

/-- Reglament, del 12 d’octubre del 2022, de l’Esquema nacional de seguretat del Principat d’Andorra (Text refós sense caràcter oficial)

14 remisiones internas, 0 no resuelven. -/
theorem «R20221012G».remisiones : bienFormada «R20221012G» = true ∧ fallos «R20221012G» = [] := by
  decide +kernel

end AdLaw.Normas
