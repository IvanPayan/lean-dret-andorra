import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei de la taxa sobre la tinença de vehicles, del 5 d’abril de 1994 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-16) -/
def «L19940405A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩]
  citas := [
    ⟨1, 12582912000, none, false⟩,
    ⟨0, 27262976000, none, false⟩]

/-- Llei de la taxa sobre la tinença de vehicles, del 5 d’abril de 1994 (Text refós sense caràcter oficial)

2 remisiones internas, 0 no resuelven. -/
theorem «L19940405A».remisiones : bienFormada «L19940405A» = true ∧ fallos «L19940405A» = [] := by
  decide +kernel

end AdLaw.Normas
