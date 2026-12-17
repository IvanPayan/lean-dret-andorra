import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 33/2014 del 27 de novembre, de creació de la societat pública Andorra Telecom, SAU (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2014033» : Norma where
  articulos := [
    ⟨2097152000, [1, 2, 3, 4], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩]
  citas := [
    ⟨0, 2097152000, some 4, false⟩,
    ⟨1, 12582912000, none, false⟩,
    ⟨2, 12582912000, some 1, false⟩,
    ⟨3, 12582912000, some 2, false⟩,
    ⟨4, 12582912000, some 1, false⟩]

/-- Llei 33/2014 del 27 de novembre, de creació de la societat pública Andorra Telecom, SAU (Text refós sense caràcter oficial)

5 remisiones internas, 0 no resuelven. -/
theorem «L2014033».remisiones : bienFormada «L2014033» = true ∧ fallos «L2014033» = [] := by
  decide +kernel

end AdLaw.Normas
