import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 17 de novembre del 2004, pel qual es determina el valor del sòl de cessió obligatòria i gratuïta en sòl urbà consolidat i l'equivalència de compensació entre sòls desproveïts d'aprofitament (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20041117B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩]
  citas := []

/-- Reglament, del 17 de novembre del 2004, pel qual es determina el valor del sòl de cessió obligatòria i gratuïta en sòl urbà consolidat i l'equivalència de compensació entre sòls desproveïts d'aprofitament

0 remisiones internas, 0 no resuelven. -/
theorem «R20041117B».remisiones : bienFormada «R20041117B» = true ∧ fallos «R20041117B» = [] := by
  decide +kernel

end AdLaw.Normas
