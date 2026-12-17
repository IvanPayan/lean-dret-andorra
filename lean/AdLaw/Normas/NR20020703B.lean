import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 3 de juliol del 2002, de l'impost indirecte sobre la prestació de serveis d'assegurança (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20020703B» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩,
    ⟨27262976000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨29360128000, [], false, true⟩]
  citas := [
    ⟨1, 18874368000, none, false⟩,
    ⟨2, 20971520000, none, false⟩,
    ⟨3, 25165824000, none, true⟩,
    ⟨0, 27262976000, none, false⟩]

/-- Reglament, del 3 de juliol del 2002, de l'impost indirecte sobre la prestació de serveis d'assegurança (Text refós sense caràcter oficial)

4 remisiones internas, 0 no resuelven. -/
theorem «R20020703B».remisiones : bienFormada «R20020703B» = true ∧ fallos «R20020703B» = [] := by
  decide +kernel

end AdLaw.Normas
