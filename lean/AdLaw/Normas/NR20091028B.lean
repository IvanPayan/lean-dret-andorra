import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 28 d’octubre del 2009, regulador de l’ús dels desfibril·ladors externs automàtics i semiautomàtics per part de personal no sanitari (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20091028B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4, 5, 6], false, true⟩,
    ⟨12582912000, [1, 2], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [], false, true⟩]
  citas := [
    ⟨1, 4194304000, none, true⟩,
    ⟨0, 8388608000, none, false⟩,
    ⟨2, 8388608000, none, true⟩]

/-- Reglament, del 28 d’octubre del 2009, regulador de l’ús dels desfibril·ladors externs automàtics i semiautomàtics per part de personal no sanitari (Text refós sense caràcter oficial)

3 remisiones internas, 0 no resuelven. -/
theorem «R20091028B».remisiones : bienFormada «R20091028B» = true ∧ fallos «R20091028B» = [] := by
  decide +kernel

end AdLaw.Normas
