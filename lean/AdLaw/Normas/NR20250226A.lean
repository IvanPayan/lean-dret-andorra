import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 26 de febrer del 2025, de modificació del Reglament de desenvolupament de la Llei 8/2022, del 31 de març, de seguretat privada (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20250226A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [1, 2], false, true⟩,
    ⟨25165824000, [1, 2], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4], false, true⟩,
    ⟨31457280000, [1, 2, 3, 4, 5, 6, 7, 8, 9], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [1, 2, 3, 4], false, true⟩,
    ⟨37748736000, [1, 2], false, true⟩,
    ⟨39845888000, [1, 2, 3, 4], false, true⟩,
    ⟨41943040000, [1, 2], false, true⟩,
    ⟨44040192000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨46137344000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨48234496000, [1, 2, 3], false, true⟩,
    ⟨50331648000, [1, 2, 3, 4], false, true⟩,
    ⟨52428800000, [1, 2, 3], false, true⟩,
    ⟨54525952000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨56623104000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨1, 6291456000, none, false⟩,
    ⟨2, 12582912000, none, false⟩,
    ⟨3, 16777216000, none, false⟩,
    ⟨8, 16777216000, none, false⟩,
    ⟨4, 27262976000, none, false⟩,
    ⟨6, 27262976000, none, false⟩,
    ⟨7, 27262976000, none, false⟩,
    ⟨9, 46137344000, none, true⟩,
    ⟨0, 50331648000, none, false⟩,
    ⟨5, 52428800000, none, false⟩]

/-- Reglament, del 26 de febrer del 2025, de modificació del Reglament de desenvolupament de la Llei 8/2022, del 31 de març, de seguretat privada

10 remisiones internas, 0 no resuelven. -/
theorem «R20250226A».remisiones : bienFormada «R20250226A» = true ∧ fallos «R20250226A» = [] := by
  decide +kernel

end AdLaw.Normas
