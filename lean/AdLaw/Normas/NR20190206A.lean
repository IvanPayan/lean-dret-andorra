import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 6 de febrer del 2019, regulador del Registre de Prestadors de Serveis a Fideïcomisos i Instruments Jurídics Anàlegs (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20190206A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩,
    ⟨29360128000, [], false, true⟩,
    ⟨31457280000, [], false, true⟩,
    ⟨33554432000, [], false, true⟩]
  citas := [
    ⟨0, 2097152000, none, false⟩,
    ⟨1, 2097152000, none, false⟩,
    ⟨2, 2097152000, none, false⟩,
    ⟨3, 2097152000, none, false⟩,
    ⟨5, 2097152000, none, false⟩,
    ⟨6, 2097152000, none, false⟩,
    ⟨4, 14680064000, none, false⟩,
    ⟨7, 14680064000, none, false⟩,
    ⟨8, 18874368000, none, false⟩,
    ⟨9, 29360128000, none, true⟩]

/-- Reglament, del 6 de febrer del 2019, regulador del Registre de Prestadors de Serveis a Fideïcomisos i Instruments Jurídics Anàlegs (Text refós sense caràcter oficial)

10 remisiones internas, 0 no resuelven. -/
theorem «R20190206A».remisiones : bienFormada «R20190206A» = true ∧ fallos «R20190206A» = [] := by
  decide +kernel

end AdLaw.Normas
