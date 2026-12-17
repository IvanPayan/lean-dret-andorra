import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 14 de setembre del 2011, d’aplicació de la Llei 92/2010, del 16 de desembre, d’horaris comercials i de dret al descans setmanal en diumenge per a les persones que treballen en el comerç, modificada per la Llei 7/2011, del 12 d’agost (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20110914A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [1, 2, 3], false, true⟩,
    ⟨23068672000, [1], false, true⟩,
    ⟨25165824000, [1, 2, 3], false, true⟩,
    ⟨27262976000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 23068672000, none, true⟩]

/-- Reglament, del 14 de setembre del 2011, d’aplicació de la Llei 92/2010, del 16 de desembre, d’horaris comercials i de dret al descans setmanal en diumenge per a les persones que treballen en el comerç, modificada per la Llei 7/2011, del 12 d’agost (Text refós sense caràcter oficial)

1 remisiones internas, 0 no resuelven. -/
theorem «R20110914A».remisiones : bienFormada «R20110914A» = true ∧ fallos «R20110914A» = [] := by
  decide +kernel

end AdLaw.Normas
