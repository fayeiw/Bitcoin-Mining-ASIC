# Bitcoin Mining ASIC – SHA-256 in Verilog

Bitcoin Mining ASIC is a fully modular, pipelined implementation of the **SHA-256 hash function** in **Verilog**, designed for cryptocurrency mining, FPGA prototyping, and ASIC exploration.  
This project demonstrates the complete Bitcoin hashing pipeline, from nonce generation to target checking.

## Features
- 256-bit SHA-256 hashing pipeline (64-round unrolled design)
- Modular components for nonce generation, message scheduling, padding, and round computation
- Difficulty target comparison for mining validation
- Synthesizable on FPGA and suitable for ASIC flows
- Clean separation of datapath and control logic

## Project Structure
| File | Description |
|------|-------------|
| `bitcoin_mining_asic.v` | Top-level integration of all modules. |
| `control_unit.v` | Generates control signals and sequencing for hashing. |
| `nonce_generator.v` | Produces nonces for block headers. |
| `weight_padder.v` | Pads message block (first 512-bit block). |
| `second_weight_padder.v` | Handles padding for continuation blocks. |
| `message_schedule.v` | Expands message block into 64 32-bit words. |
| `sha256_k_rom.v` | Stores SHA-256 round constants. |
| `sha256_round.v` | Implements one SHA-256 round (Σ/σ, Ch, Maj). |
| `sha256_pipeline.v` | 64-stage pipelined SHA-256 core. |
| `sha256_target_checker.v` | Compares computed hash to difficulty target. |

## Architecture Overview
The ASIC follows the **Bitcoin mining hash cycle**:
1. **Nonce Generation**: A unique nonce is appended to block header data.
2. **Padding**: The message is padded to 512 or 1024 bits as required.
3. **Message Scheduling**: The block is expanded into 64 words.
4. **SHA-256 Pipeline**: The data flows through 64 rounds of SHA-256 computation.
5. **Target Checking**: Final hash is compared against the target to determine success.

**Pipeline Stages**:
| Stage | Module | Function |
|-------|---------|----------|
| 1 | `nonce_generator.v` | Generate nonce. |
| 2 | `weight_padder.v` / `second_weight_padder.v` | Pad block. |
| 3 | `message_schedule.v` | Expand block into 64 words. |
| 4 | `sha256_pipeline.v` (with `sha256_round.v`, `sha256_k_rom.v`) | 64-round hashing pipeline. |
| 5 | `sha256_target_checker.v` | Verify hash against target. |

## Verification
Verification is performed using **directed testbenches** written in Verilog.  
- Each submodule (padding, schedule, round, pipeline, target checker) has standalone test vectors.  
- Top-level integration is verified with known Bitcoin block header data and expected SHA-256 outputs.  
- Waveforms are analyzed with GTKWave for debugging and validation.  

## Testing
To run simulations:
1. Compile RTL files in your simulator (Icarus Verilog, Verilator, ModelSim).
2. Run the top-level simulation.
3. Inspect outputs and waveforms.

Example:
```bash
iverilog -o sim bitcoin_mining_asic.v control_unit.v nonce_generator.v \
weight_padder.v second_weight_padder.v message_schedule.v \
sha256_k_rom.v sha256_round.v sha256_pipeline.v sha256_target_checker.v
vvp sim
gtkwave dump.vcd
```

## Author
Favour Anuoluwapo Iwueze
