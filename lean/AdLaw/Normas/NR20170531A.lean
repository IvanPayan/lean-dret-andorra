import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 31 de maig del 2017, de desenvolupament de la Llei 10/2017, d’intercanvi d’informació mitjançant sol·licitud prèvia i d’intercanvi d’informació espontani en matèria fiscal (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20170531A» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5, 6], false, true⟩]
  citas := [
    ⟨0, 10485760000, some 1, true⟩,
    ⟨1, 10485760000, some 2, true⟩,
    ⟨2, 10485760000, some 3, true⟩,
    ⟨3, 10485760000, some 4, true⟩,
    ⟨4, 10485760000, some 5, true⟩]

/-- Reglament, del 31 de maig del 2017, de desenvolupament de la Llei 10/2017, d’intercanvi d’informació mitjançant sol·licitud prèvia i d’intercanvi d’informació espontani en matèria fiscal

5 remisiones internas, 0 no resuelven. -/
theorem «R20170531A».remisiones : bienFormada «R20170531A» = true ∧ fallos «R20170531A» = [] := by
  decide +kernel

end AdLaw.Normas
