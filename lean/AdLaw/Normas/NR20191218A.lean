import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 18 de desembre del 2019, de l’exercici del dret a obtenir una segona opinió mèdica (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20191218A» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, false⟩,
    ⟨1, 8388608000, none, false⟩]

/-- Reglament, del 18 de desembre del 2019, de l’exercici del dret a obtenir una segona opinió mèdica

2 remisiones internas, 0 no resuelven. -/
theorem «R20191218A».remisiones : bienFormada «R20191218A» = true ∧ fallos «R20191218A» = [] := by
  decide +kernel

end AdLaw.Normas
