import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 27 d’octubre de 1994, de la Taxa sobre la tinença de vehicles (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «R19941027B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨2, 4194304000, some 2, true⟩,
    ⟨4, 4194304000, some 2, true⟩,
    ⟨0, 16777216000, some 1, false⟩,
    ⟨1, 16777216000, some 1, true⟩,
    ⟨3, 16777216000, some 1, true⟩]

/-- Reglament, del 27 d’octubre de 1994, de la Taxa sobre la tinença de vehicles (Text refós sense caràcter oficial)

5 remisiones internas, 0 no resuelven. -/
theorem «R19941027B».remisiones : bienFormada «R19941027B» = true ∧ fallos «R19941027B» = [] := by
  decide +kernel

end AdLaw.Normas
