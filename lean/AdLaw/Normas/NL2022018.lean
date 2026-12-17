import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 18/2022, del 9 de juny, de creació del Col·legi Oficial d’Òptics Optometristes d’Andorra (COOOA) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2022018» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [], false, true⟩]
  citas := []

/-- Llei 18/2022, del 9 de juny, de creació del Col·legi Oficial d’Òptics Optometristes d’Andorra (COOOA)

0 remisiones internas, 0 no resuelven. -/
theorem «L2022018».remisiones : bienFormada «L2022018» = true ∧ fallos «L2022018» = [] := by
  decide +kernel

end AdLaw.Normas
