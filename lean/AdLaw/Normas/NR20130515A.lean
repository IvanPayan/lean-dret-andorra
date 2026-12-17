import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 15 de maig del 2013, relatiu a la gestió, la recaptació i la liquidació de les taxes establertes per la Llei 14/2012 de salut animal i seguretat alimentària, del 12 de juliol del 2012 (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20130515A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩,
    ⟨23068672000, [], false, true⟩,
    ⟨25165824000, [], false, true⟩]
  citas := []

/-- Reglament, del 15 de maig del 2013, relatiu a la gestió, la recaptació i la liquidació de les taxes establertes per la Llei 14/2012 de salut animal i seguretat alimentària, del 12 de juliol del 2012 (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «R20130515A».remisiones : bienFormada «R20130515A» = true ∧ fallos «R20130515A» = [] := by
  decide +kernel

end AdLaw.Normas
