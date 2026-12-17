import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Llei 16/2022, del 30 de maig, de text consolidat per al foment de la rehabilitació del parc immobiliari, la millora de l’eficiència energètica dels edificis i l’ús de les energies renovables (texto servido por el Portal Jurídic el 2026-12-17) -/
def «L2022016» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3, 4], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [1, 2], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3, 4, 5, 6, 7], false, true⟩,
    ⟨16777216000, [1, 2, 3, 4], false, true⟩,
    ⟨18874368000, [1, 2, 3], false, true⟩,
    ⟨20971520000, [1, 2, 3, 4], false, true⟩,
    ⟨23068672000, [1, 2, 3], false, true⟩,
    ⟨25165824000, [], false, true⟩]
  citas := [
    ⟨1, 6291456000, none, false⟩,
    ⟨2, 14680064000, some 1, false⟩,
    ⟨0, 25165824000, none, false⟩]

/-- Llei 16/2022, del 30 de maig, de text consolidat per al foment de la rehabilitació del parc immobiliari, la millora de l’eficiència energètica dels edificis i l’ús de les energies renovables

3 remisiones internas, 0 no resuelven. -/
theorem «L2022016».remisiones : bienFormada «L2022016» = true ∧ fallos «L2022016» = [] := by
  decide +kernel

end AdLaw.Normas
