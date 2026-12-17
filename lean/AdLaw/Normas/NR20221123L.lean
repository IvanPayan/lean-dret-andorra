import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 23 de novembre del 2022, del reconeixement mèdic d’aptitud per a la pràctica de l’esport i l’obtenció del certificat oficial mèdic esportiu (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20221123L» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, true⟩]

/-- Reglament, del 23 de novembre del 2022, del reconeixement mèdic d’aptitud per a la pràctica de l’esport i l’obtenció del certificat oficial mèdic esportiu (Text refós sense caràcter oficial)

1 remisiones internas, 0 no resuelven. -/
theorem «R20221123L».remisiones : bienFormada «R20221123L» = true ∧ fallos «R20221123L» = [] := by
  decide +kernel

end AdLaw.Normas
