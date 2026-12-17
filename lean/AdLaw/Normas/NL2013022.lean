import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 22/2013, del 28 de novembre, en què s’estableixen mesures contra la morositat (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2013022» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, true⟩,
    ⟨1, 6291456000, some 4, false⟩,
    ⟨3, 10485760000, none, false⟩,
    ⟨2, 12582912000, none, false⟩]

/-- Llei 22/2013, del 28 de novembre, en què s’estableixen mesures contra la morositat

4 remisiones internas, 0 no resuelven. -/
theorem «L2013022».remisiones : bienFormada «L2013022» = true ∧ fallos «L2013022» = [] := by
  decide +kernel

end AdLaw.Normas
