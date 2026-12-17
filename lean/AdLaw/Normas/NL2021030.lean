import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 30/2021, de l’11 de novembre, de mesures de protecció i de flexibilització del mercat d’arrendament d’habitatge, de les condicions essencials dels habitatges de preu assequible i de millora del poder adquisitiu (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2021030» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3], false, true⟩]
  citas := []

/-- Llei 30/2021, de l’11 de novembre, de mesures de protecció i de flexibilització del mercat d’arrendament d’habitatge, de les condicions essencials dels habitatges de preu assequible i de millora del poder adquisitiu (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «L2021030».remisiones : bienFormada «L2021030» = true ∧ fallos «L2021030» = [] := by
  decide +kernel

end AdLaw.Normas
