import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 16 de setembre del 2015, que regula l’actuació dels facultatius independents experts en valoració de patologies, discapacitats i dany corporal en l’àmbit de la seguretat social i el procediment de designació (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20150916B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3, 4], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩]
  citas := [
    ⟨0, 4194304000, none, true⟩,
    ⟨1, 6291456000, none, true⟩]

/-- Reglament, del 16 de setembre del 2015, que regula l’actuació dels facultatius independents experts en valoració de patologies, discapacitats i dany corporal en l’àmbit de la seguretat social i el procediment de designació

2 remisiones internas, 0 no resuelven. -/
theorem «R20150916B».remisiones : bienFormada «R20150916B» = true ∧ fallos «R20150916B» = [] := by
  decide +kernel

end AdLaw.Normas
