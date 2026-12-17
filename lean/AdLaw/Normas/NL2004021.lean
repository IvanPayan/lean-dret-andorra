import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 21/2004, del 14 de desembre, qualificada de mesures d’adaptació de la Llei qualificada d’immigració, del 14 de maig del 2002, al règim transitori d’accés al mercat de treball establert entre la Unió Europea i els nous estats membres (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2004021» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩]
  citas := []

/-- Llei 21/2004, del 14 de desembre, qualificada de mesures d’adaptació de la Llei qualificada d’immigració, del 14 de maig del 2002, al règim transitori d’accés al mercat de treball establert entre la Unió Europea i els nous estats membres

0 remisiones internas, 0 no resuelven. -/
theorem «L2004021».remisiones : bienFormada «L2004021» = true ∧ fallos «L2004021» = [] := by
  decide +kernel

end AdLaw.Normas
