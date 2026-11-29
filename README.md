# SKY130 CMOS Inverter — Full-Custom Schematic, Layout & SPICE Extraction

Full-custom CMOS inverter designed on the **SkyWater 130 nm (`sky130A`)** open-source PDK using **Xschem** for schematic capture / VTC characterization and **Magic VLSI** for physical layout and parasitic RC extraction (**NGSpice**).

---

## Design Specifications (`sky130A`)

| Parameter | Value |
| :--- | :--- |
| **Technology / PDK** | SkyWater `130 nm` (`sky130A`, Typical-Typical `tt` corner) |
| **Supply Voltage (`VDD`)** | `1.8 V` |
| **NMOS (`sky130_fd_pr__nfet_01v8`)** | `W = 1.1 µm`, `L = 0.15 µm` (`ad = as = 0.44`, `pd = ps = 3`) |
| **PMOS (`sky130_fd_pr__pfet_01v8`)** | `W = 2.1 µm`, `L = 0.15 µm` (`ad = as = 0.84`, `pd = ps = 5`) |
| **P/N Sizing Ratio** | `2.1 / 1.1 ≈ 1.91×` (carrier mobility balancing for symmetric VTC) |
| **Extracted Supply Capacitance** | `C(vdd, vss) = 2.7722 fF` |

---

## Repository Structure

```text
inverter/
├── inv.sch                     # CMOS inverter core schematic (Xschem)
├── inv_vtc.sym                 # Reusable symbol for inverter subcircuit
├── inv_vtc.sch                 # DC Voltage Transfer Characteristic (VTC) testbench
├── inv_test.sch                # Transient switching simulation testbench
├── inverter_layout.mag         # Physical layout database (Magic VLSI)
├── inverter_layout.ext         # Extracted layout connectivity & parasitics (Magic)
├── inverter_layout.spice       # Post-layout extracted SPICE netlist + transient stimulus
├── inverter_layout_backup.spice# Reference extracted SPICE backup
└── xschemrc                    # Xschem configuration referencing SKY130A symbols/libraries
```

---

## Reproducing Simulations Locally

> **Note:** Update the `.include` / `.lib` paths inside `inverter/inverter_layout.spice` and `inverter/xschemrc` to point to your local `$PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice` installation before running simulations.

```bash
# Open schematic in Xschem
cd inverter && xschem inv_vtc.sch

# Open layout in Magic VLSI
magic -T sky130A inverter_layout.mag

# Run post-layout transient simulation in NGSpice (1.8V supply, 50ns period pulse)
ngspice inverter_layout.spice
```

---

## License

Released under the [MIT License](LICENSE).
