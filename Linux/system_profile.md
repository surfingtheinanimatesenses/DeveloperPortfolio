# Workstation System Profile

**Student:** Archit Shukla (`2601010043`)  
**Environment:** Ubuntu 24.04.4 LTS (WSL2)  
**Collected Using:** `lscpu`, `free -h`, `lsblk`, `uname -a`

## Hardware & OS Specifications

| Component | Specification |
| :--- | :--- |
| CPU Model & Cores | 13th Gen Intel(R) Core(TM) i5-13450HX (8 physical cores, 16 logical CPUs via 2 threads/core) |
| Total & Available RAM | 7.6 GiB total allocated to WSL2 (7.1 GiB available, 521 MiB used) |
| Primary Storage | 1 TB virtual root volume (`/dev/sdd`, 1007 GiB usable) backed by NVMe SSD (`KBG60ZNT1T02 LS KIOXIA`, 953.9 GB) |
| Operating System & Kernel | Ubuntu 24.04.4 LTS (Noble Numbat) — Linux kernel `6.6.87.2-microsoft-standard-WSL2` (`x86_64`) |

---

## Binary Number Representation

### 1. Decimal to Binary Conversion: `75₁₀` → Binary

Repeatedly divide `75` by `2` and record each quotient and remainder until the quotient reaches `0`:

- `75 ÷ 2 = 37` remainder **1** *(Least Significant Bit)*
- `37 ÷ 2 = 18` remainder **1**
- `18 ÷ 2 = 9` remainder **0**
- `9 ÷ 2 = 4` remainder **1**
- `4 ÷ 2 = 2` remainder **0**
- `2 ÷ 2 = 1` remainder **0**
- `1 ÷ 2 = 0` remainder **1** *(Most Significant Bit)*

Reading the remainders from bottom to top gives: **`75₁₀ = 1001011₂`**

*(Check: `64 + 0 + 0 + 8 + 0 + 2 + 1 = 75`)*

### 2. Binary to Decimal Conversion: `110101₂` → Decimal

Using the positional weight method (powers of `2` from `2⁵` down to `2⁰`):

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Power of 2** | 2⁵ | 2⁴ | 2³ | 2² | 2¹ | 2⁰ |
| **Positional Weight** | 32 | 16 | 8 | 4 | 2 | 1 |
| **Contribution** | 32 | 16 | 0 | 4 | 0 | 1 |

`110101₂ = (1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)`  
`110101₂ = 32 + 16 + 0 + 4 + 0 + 1 = 53₁₀`

### 3. Why Computers Use Binary Internally

Computers use binary internally because digital hardware relies on billions of microscopic transistors that act as high-speed switches representing two reliable voltage states—ON (`1`) and OFF (`0`)—which keeps logic circuits simple, fast, and resistant to electrical noise.
