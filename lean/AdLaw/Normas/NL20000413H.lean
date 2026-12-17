import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei dels vedats de caça, del 13 d’abril del 2000 (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L20000413H» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩]
  citas := []

/-- Llei dels vedats de caça, del 13 d’abril del 2000

0 remisiones internas, 0 no resuelven. -/
theorem «L20000413H».remisiones : bienFormada «L20000413H» = true ∧ fallos «L20000413H» = [] := by
  decide +kernel

end AdLaw.Normas
