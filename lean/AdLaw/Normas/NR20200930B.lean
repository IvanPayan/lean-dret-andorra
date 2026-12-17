import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 30 de setembre del 2020, de les capacitacions dels professionals que presten servei en l’àmbit executiu de la instal·lació, del muntatge i de l’obra en l’edificació, en el context de la transició energètica (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20200930B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4, 5], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [], false, true⟩]
  citas := [
    ⟨1, 10485760000, some 2, false⟩,
    ⟨0, 14680064000, none, false⟩]

/-- Reglament, del 30 de setembre del 2020, de les capacitacions dels professionals que presten servei en l’àmbit executiu de la instal·lació, del muntatge i de l’obra en l’edificació, en el context de la transició energètica (Text refós sense caràcter oficial)

2 remisiones internas, 0 no resuelven. -/
theorem «R20200930B».remisiones : bienFormada «R20200930B» = true ∧ fallos «R20200930B» = [] := by
  decide +kernel

end AdLaw.Normas
