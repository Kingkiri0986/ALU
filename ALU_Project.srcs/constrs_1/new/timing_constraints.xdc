# Clock constraint - 100 MHz (10 ns period)
create_clock -period 10.000 -name clk -waveform {0.000 5.000} [get_ports clk]

# Input delays - assume inputs arrive 2ns after clock edge
set_input_delay -clock clk -min 1.0 [get_ports {a[*] b[*] opcode[*] rst_n}]
set_input_delay -clock clk -max 2.0 [get_ports {a[*] b[*] opcode[*] rst_n}]

# Output delays - assume outputs must be stable 2ns before next clock
set_output_delay -clock clk -min -0.5 [get_ports {result[*] zero overflow}]
set_output_delay -clock clk -max 2.0 [get_ports {result[*] zero overflow}]

# False paths for reset (async reset)
set_false_path -from [get_ports rst_n] -to [all_registers]

# Max fanout constraint
set_max_fanout 20 [current_design]
```

3. Save the file

---

## Part 4: Run Synthesis

### Step 1: Check Syntax
1. In Flow Navigator, under **"Synthesis"**, click **"RTL Analysis"** → **"Open Elaborated Design"**
2. Wait for elaboration to complete (10-30 seconds)
3. Check Messages tab at bottom - should see "Elaboration completed successfully"
4. Click **"Schematic"** in the top toolbar to view the circuit schematic
5. Close the Elaborated Design (File → Close Elaborated Design)

### Step 2: Run Synthesis
1. In Flow Navigator, click **"Run Synthesis"** (under Synthesis)
2. In the dialog, keep defaults:
   - Number of jobs: 4 (uses multiple CPU cores)
   - Click **"OK"**
3. Synthesis will take 1-3 minutes
4. Watch the top-right corner for progress
5. When complete, a dialog appears - select **"Open Synthesized Design"**
6. Click **"OK"**

### Step 3: Analyze Synthesis Results
1. The synthesized design opens automatically
2. View the schematic: Click **"Schematic"** in toolbar
3. Check **Reports** in the bottom panel:
   - Click **"Report Utilization"** in Flow Navigator → Synthesis
   - Look for:
     - **LUTs**: Should be ~100-200
     - **Flip-Flops**: Should be ~33 (16 for result + others)
     - **DSPs**: Might be 0-1 (if multiplier is inferred)

### Step 4: Check Synthesis Warnings
1. Go to **"Messages"** tab at bottom
2. Look for Critical Warnings or Errors
3. Common acceptable warnings:
   - "Found x-bit latch" - might need to fix incomplete case statements
   - If you see latches, add `default` cases in your `always @(*)` block

---

## Part 5: Timing Analysis (Pre-Implementation)

### Step 1: Generate Timing Report
1. With Synthesized Design open, go to **"Reports"** → **"Timing"** → **"Report Timing Summary"**
2. Click **"OK"** with default settings
3. A timing report opens

### Step 2: Understand Timing Report
Look for these sections:

**Worst Negative Slack (WNS)**:
- This should be **positive** or **zero**
- Negative value means timing violation
- Target: WNS ≥ 0 ns

**Total Negative Slack (TNS)**:
- Sum of all negative slacks
- Target: TNS = 0 ns

**Worst Hold Slack (WHS)**:
- Should be **positive**
- Target: WHS ≥ 0 ns

### Step 3: Check Clock Summary
1. In timing report, find **"Clock Summary"** section
2. Verify your clock:
   - Period: 10.000 ns
   - Frequency: 100.000 MHz

---

## Part 6: Implementation

### Step 1: Run Implementation
1. In Flow Navigator, click **"Run Implementation"** (under Implementation)
2. Dialog appears - keep defaults
3. Click **"OK"**
4. Implementation takes 2-5 minutes (Place & Route)
5. When complete, select **"Open Implemented Design"**
6. Click **"OK"**

### Step 2: Check Implementation Results
1. In Flow Navigator, click **"Report Utilization"** (under Implementation)
2. Check resource usage is still reasonable
3. Click **"Report Timing Summary"** (under Implementation)

---

## Part 7: Timing Closure Process

### Step 1: Analyze Post-Implementation Timing
1. Open the **Timing Summary Report** (from Implementation)
2. Check the key metrics:
```
Design Timing Summary
WNS (Worst Negative Slack): Target ≥ 0.0 ns
TNS (Total Negative Slack): Target = 0.0 ns
WHS (Worst Hold Slack): Target ≥ 0.0 ns