import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 24/2023, del 28 de novembre, mesures d’estímul i d’estabilitat del mercat d’arrendament d’habitatges (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2023024» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, false⟩,
    ⟨1, 4194304000, some 4, false⟩]

/-- Llei 24/2023, del 28 de novembre, mesures d’estímul i d’estabilitat del mercat d’arrendament d’habitatges

2 remisiones internas, 0 no resuelven. -/
theorem «L2023024».remisiones : bienFormada «L2023024» = true ∧ fallos «L2023024» = [] := by
  decide +kernel

end AdLaw.Normas
