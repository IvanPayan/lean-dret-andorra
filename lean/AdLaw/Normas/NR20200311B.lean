import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, de l’11 de març del 2020, que fixa els requisits per obtenir la capacitació professional de transportista de transport públic de viatgers o de mercaderies (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20200311B» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [], false, true⟩,
    ⟨6291456000, [1, 2], false, true⟩,
    ⟨8388608000, [1, 2, 3, 4], false, true⟩,
    ⟨10485760000, [1, 2, 3, 4], false, true⟩,
    ⟨12582912000, [], false, true⟩,
    ⟨14680064000, [1, 2, 3], false, true⟩,
    ⟨16777216000, [1, 2], false, true⟩]
  citas := []

/-- Reglament, de l’11 de març del 2020, que fixa els requisits per obtenir la capacitació professional de transportista de transport públic de viatgers o de mercaderies

0 remisiones internas, 0 no resuelven. -/
theorem «R20200311B».remisiones : bienFormada «R20200311B» = true ∧ fallos «R20200311B» = [] := by
  decide +kernel

end AdLaw.Normas
