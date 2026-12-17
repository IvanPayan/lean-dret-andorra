import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 14 de gener del 2026, de desenvolupament de determinades qüestions previstes a la Llei 15/2025, del 15 de juliol, del dipòsit legal, relatives a la constitució i la gestió del dipòsit legal de les publicacions en línia, i altres qüestions procedimentals (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20260114B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩]
  citas := [
    ⟨0, 16777216000, some 4, true⟩,
    ⟨1, 16777216000, some 5, true⟩,
    ⟨2, 20971520000, none, true⟩]

/-- Reglament, del 14 de gener del 2026, de desenvolupament de determinades qüestions previstes a la Llei 15/2025, del 15 de juliol, del dipòsit legal, relatives a la constitució i la gestió del dipòsit legal de les publicacions en línia, i altres qüestions procedimentals

3 remisiones internas, 0 no resuelven. -/
theorem «R20260114B».remisiones : bienFormada «R20260114B» = true ∧ fallos «R20260114B» = [] := by
  decide +kernel

end AdLaw.Normas
