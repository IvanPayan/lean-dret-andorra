import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 2 d’agost del 2017, de desenvolupament de la Llei 19/2016, del 30 de novembre, d’intercanvi automàtic d’informació en matèria fiscal (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20170802A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := [
    ⟨1, 4194304000, none, true⟩,
    ⟨2, 6291456000, none, true⟩,
    ⟨3, 8388608000, none, true⟩,
    ⟨0, 10485760000, some 1, false⟩]

/-- Reglament, del 2 d’agost del 2017, de desenvolupament de la Llei 19/2016, del 30 de novembre, d’intercanvi automàtic d’informació en matèria fiscal (Text refós sense caràcter oficial)

4 remisiones internas, 0 no resuelven. -/
theorem «R20170802A».remisiones : bienFormada «R20170802A» = true ∧ fallos «R20170802A» = [] := by
  decide +kernel

end AdLaw.Normas
