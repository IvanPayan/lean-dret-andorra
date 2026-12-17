import AdLaw.Nucleo

/-! Datos extraídos del Portal Jurídic del Principat d'Andorra (https://www.portaljuridicandorra.ad).
    Los textos consolidados del portal no tienen carácter oficial; el único texto auténtico es el del BOPA.
    Ni el Govern d’Andorra ni el Servei del BOPA participan en este proyecto. -/

set_option maxRecDepth 200000
set_option maxHeartbeats 0
namespace AdLaw.Normas
open AdLaw

/-- Reglament, del 31 de març del 2021, de l’estructura organitzativa, el funcionament, les missions i les competències de l’Oficina de Processos de l’Administració General (Text refós sense caràcter oficial) (texto servido por el Portal Jurídic el 2026-12-17) -/
def «R20210331C» : Norma where
  articulos := [
    ⟨2097152000, [], false, true⟩,
    ⟨4194304000, [1, 2, 3], false, true⟩,
    ⟨6291456000, [], false, true⟩,
    ⟨8388608000, [], false, true⟩,
    ⟨10485760000, [], false, true⟩,
    ⟨12582912000, [1, 2, 3, 4], false, true⟩,
    ⟨14680064000, [1, 2], false, true⟩]
  citas := []

/-- Reglament, del 31 de març del 2021, de l’estructura organitzativa, el funcionament, les missions i les competències de l’Oficina de Processos de l’Administració General (Text refós sense caràcter oficial)

0 remisiones internas, 0 no resuelven. -/
theorem «R20210331C».remisiones : bienFormada «R20210331C» = true ∧ fallos «R20210331C» = [] := by
  decide +kernel

end AdLaw.Normas
