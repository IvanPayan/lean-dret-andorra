import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 3 d’octubre del 2012, regulador de les disposicions mínimes de seguretat i de salut en la utilització dels equips de treball (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20121003F» : Norma where
  articulos := [
    ⟨2097152000, [1, 2], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2, 3], false, true⟩,
    ⟨8388608000, [1, 2], false, true⟩,
    ⟨10485760000, [1, 2, 3], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [], false, true⟩,
    ⟨16777216000, [1, 2, 3], false, true⟩,
    ⟨18874368000, [], false, true⟩,
    ⟨20971520000, [], false, true⟩]
  citas := [
    ⟨0, 6291456000, none, true⟩]

/-- Reglament, del 3 d’octubre del 2012, regulador de les disposicions mínimes de seguretat i de salut en la utilització dels equips de treball

1 remisiones internas, 0 no resuelven. -/
theorem «R20121003F».remisiones : bienFormada «R20121003F» = true ∧ fallos «R20121003F» = [] := by
  decide +kernel

end AdLaw.Normas
