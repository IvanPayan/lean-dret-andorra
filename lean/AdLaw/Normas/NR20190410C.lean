import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament sobre el reconeixement de les entitats a què fa referència l’article 38‘ter’.2.‘B’.‘d’de la Llei 10/2018, del 17 de maig, qualificada de modificació de la Llei 9/2012, del 31 de maig, de modificació de la Llei qualificada d’immigració (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20190410C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, false⟩,
    ⟨1, 6291456000, none, true⟩,
    ⟨2, 6291456000, none, true⟩,
    ⟨8, 6291456000, none, true⟩,
    ⟨4, 8388608000, none, true⟩,
    ⟨6, 8388608000, none, true⟩,
    ⟨7, 8388608000, none, true⟩,
    ⟨3, 12582912000, none, false⟩,
    ⟨5, 14680064000, none, true⟩]

/-- Reglament sobre el reconeixement de les entitats a què fa referència l’article 38‘ter’.2.‘B’.‘d’de la Llei 10/2018, del 17 de maig, qualificada de modificació de la Llei 9/2012, del 31 de maig, de modificació de la Llei qualificada d’immigració

9 remisiones internas, 0 no resuelven. -/
theorem «R20190410C».remisiones : bienFormada «R20190410C» = true ∧ fallos «R20190410C» = [] := by
  decide +kernel

end AdLaw.Normas
