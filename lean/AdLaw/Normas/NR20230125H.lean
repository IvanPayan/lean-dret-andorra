import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament d’aplicació de la Llei dels agents i gestors immobiliaris (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20230125H» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4], false, true⟩,
    ⟨31457280000, [1, 2], false, true⟩,
    ⟨33554432000, [1, 2, 3], false, true⟩,
    ⟨35651584000, [1, 2, 3], false, true⟩,
    ⟨37748736000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨5, 2097152000, some 2, false⟩,
    ⟨0, 4194304000, none, false⟩,
    ⟨2, 4194304000, none, true⟩,
    ⟨3, 4194304000, none, true⟩,
    ⟨4, 4194304000, none, true⟩,
    ⟨1, 14680064000, some 1, true⟩]

/-- Reglament d’aplicació de la Llei dels agents i gestors immobiliaris (Text refós sense caràcter oficial)

6 remisiones internas, 0 no resuelven. -/
theorem «R20230125H».remisiones : bienFormada «R20230125H» = true ∧ fallos «R20230125H» = [] := by
  decide +kernel

end AdLaw.Normas
