import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 24/2021, del 14 d’octubre, de les taxes d’intercanvi aplicades a les operacions de pagament amb targeta (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2021024» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [], false, true⟩]
  citas := [
    ⟨0, 8388608000, none, false⟩]

/-- Llei 24/2021, del 14 d’octubre, de les taxes d’intercanvi aplicades a les operacions de pagament amb targeta

1 remisiones internas, 0 no resuelven. -/
theorem «L2021024».remisiones : bienFormada «L2021024» = true ∧ fallos «L2021024» = [] := by
  decide +kernel

end AdLaw.Normas
