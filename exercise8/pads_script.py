# 
# 
# Διορθωμένο Script για picorv32_wb (Exercise 8)

# 1. Single bit inputs
input_pad_names = ['wb_clk_i', 'wb_rst_i', 'wbm_ack_i', 'pcpi_wr', 'pcpi_wait', 'pcpi_ready']
# 2. Single bit outputs
output_pad_names = ['trap', 'wbm_we_o', 'wbm_stb_o', 'wbm_cyc_o', 'pcpi_valid', 'trace_valid', 'mem_instr']

# 3. 32-bit buses (Inputs)
input_pad_names_32 = ['wbm_dat_i', 'pcpi_rd', 'irq']
# 4. 32-bit buses (Outputs)
output_pad_names_32 = ['wbm_adr_o', 'wbm_dat_o', 'pcpi_insn', 'pcpi_rs1', 'pcpi_rs2', 'eoi']

# 5. 4-bit buses (Outputs)
pad_names_4 = ['wbm_sel_o']

# 6. 36-bit buses (Outputs)
pad_names_36 = ['trace_data']

# --- Generation Logic (Παραμένει ίδια, απλά τυπώνει τα σωστά ονόματα) ---

for name in input_pad_names:
    print(f"PADDI pad_{name} (.PAD({name}), .Y({name}_w), .VDD(VDD), .VSS(VSS));")

for name in output_pad_names:
    print(f"PADDO pad_{name} (.PAD({name}), .A({name}_w), .VDD(VDD), .VSS(VSS));")

for name in input_pad_names_32:
    for j in range(32):
        print(f"PADDI pad_{name}{j} (.PAD({name}[{j}]), .Y({name}_w[{j}]), .VDD(VDD), .VSS(VSS));")

for name in output_pad_names_32:
    for j in range(32):
        print(f"PADDO pad_{name}{j} (.PAD({name}[{j}]), .A({name}_w[{j}]), .VDD(VDD), .VSS(VSS));")

for name in pad_names_4:
    for j in range(4):
        print(f"PADDO pad_{name}{j} (.PAD({name}[{j}]), .A({name}_w[{j}]), .VDD(VDD), .VSS(VSS));")

for name in pad_names_36:
    for j in range(36):
        print(f"PADDO pad_{name}{j} (.PAD({name}[{j}]), .A({name}_w[{j}]), .VDD(VDD), .VSS(VSS));")
