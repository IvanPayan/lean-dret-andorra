import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 36/2022, del 24 de novembre, de creació de reserves internacionals i accés del sistema financer a assistència en forma de provisió urgent de liquiditat (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2022036» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩,
    ⟨18874368000, [], false, true⟩]
  citas := []

/-- Llei 36/2022, del 24 de novembre, de creació de reserves internacionals i accés del sistema financer a assistència en forma de provisió urgent de liquiditat

0 remisiones internas, 0 no resuelven. -/
theorem «L2022036».remisiones : bienFormada «L2022036» = true ∧ fallos «L2022036» = [] := by
  decide +kernel

end AdLaw.Normas
