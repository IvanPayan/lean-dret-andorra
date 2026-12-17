import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 27 de març del 2024, dels requisits d’accés, del procediment d’adjudicació i de gestió dels habitatges de protecció pública i del Registre de sol·licitants dels habitatges de protecció pública (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20240327C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨27262976000, [1, 2, 3], false, true⟩,
    ⟨29360128000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨31457280000, [1, 2, 3], false, true⟩,
    ⟨33554432000, [], false, true⟩,
    ⟨35651584000, [], false, true⟩,
    ⟨37748736000, [], false, true⟩]
  citas := [
    ⟨5, 10485760000, none, false⟩,
    ⟨4, 14680064000, none, false⟩,
    ⟨3, 16777216000, none, false⟩,
    ⟨2, 18874368000, none, false⟩,
    ⟨1, 20971520000, none, false⟩,
    ⟨6, 25165824000, none, false⟩,
    ⟨7, 25165824000, some 3, false⟩,
    ⟨0, 31457280000, some 1, false⟩]

/-- Reglament, del 27 de març del 2024, dels requisits d’accés, del procediment d’adjudicació i de gestió dels habitatges de protecció pública i del Registre de sol·licitants dels habitatges de protecció pública

8 remisiones internas, 0 no resuelven. -/
theorem «R20240327C».remisiones : bienFormada «R20240327C» = true ∧ fallos «R20240327C» = [] := by
  decide +kernel

end AdLaw.Normas
