import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 16/2019, del 15 de febrer, de regulació de l’establiment de preus mínims de venda dels productes del tabac (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2019016» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩,
    ⟨18874368000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨20971520000, [1, 2], false, true⟩]
  citas := [
    ⟨4, 4194304000, none, false⟩,
    ⟨0, 6291456000, none, false⟩,
    ⟨5, 6291456000, none, false⟩,
    ⟨1, 8388608000, none, false⟩,
    ⟨2, 10485760000, none, false⟩,
    ⟨3, 20971520000, none, false⟩]

/-- Llei 16/2019, del 15 de febrer, de regulació de l’establiment de preus mínims de venda dels productes del tabac

6 remisiones internas, 0 no resuelven. -/
theorem «L2019016».remisiones : bienFormada «L2019016» = true ∧ fallos «L2019016» = [] := by
  decide +kernel

end AdLaw.Normas
