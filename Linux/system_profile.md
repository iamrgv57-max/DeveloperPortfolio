# System Profile

**Student:** Raghav Kumar (`2601630013`)  
**Course:** B.Tech (AI & Robotics), Semester 1 — K.R. Mangalam University  
**Environment:** Ubuntu 26.04.1 LTS on WSL2  

## Hardware & OS Specifications

Specifications gathered using `lscpu`, `free -h`, `lsblk`, and `uname -a`:

| Component | Specification |
| --- | --- |
| CPU Model Name & Cores | AMD Ryzen 7 170 with Radeon Graphics (8 cores, 16 logical CPUs) |
| Memory (RAM) | 7.4 GiB total, 6.8 GiB available |
| Primary Storage | 1 TB (`/dev/sdd` WSL2 virtual disk, backed by 512 GB KIOXIA SSD) |
| Operating System & Kernel | Ubuntu 26.04.1 LTS — Linux `6.18.33.2-microsoft-standard-WSL2` (`x86_64`) |

---

## Binary Number Representation

### 1. Decimal to Binary Conversion: `75`

Using the repeated division-by-2 method:

- `75 ÷ 2 = 37` remainder `1` (LSB)
- `37 ÷ 2 = 18` remainder `1`
- `18 ÷ 2 = 9` remainder `0`
- `9 ÷ 2 = 4` remainder `1`
- `4 ÷ 2 = 2` remainder `0`
- `2 ÷ 2 = 1` remainder `0`
- `1 ÷ 2 = 0` remainder `1` (MSB)

Reading the remainders from bottom to top:

**`75₁₀ = 1001011₂`**

### 2. Binary to Decimal Conversion: `110101`

Using the positional weight method (powers of 2 from right to left, starting at `2⁰`):

| Bit Position | `5` | `4` | `3` | `2` | `1` | `0` |
| --- | --- | --- | --- | --- | --- | --- |
| Binary Digit | `1` | `1` | `0` | `1` | `0` | `1` |
| Positional Weight | `2⁵ = 32` | `2⁴ = 16` | `2³ = 8` | `2² = 4` | `2¹ = 2` | `2⁰ = 1` |
| Contribution | `1 × 32 = 32` | `1 × 16 = 16` | `0 × 8 = 0` | `1 × 4 = 4` | `0 × 2 = 0` | `1 × 1 = 1` |

`32 + 16 + 0 + 4 + 0 + 1 = 53`

**`110101₂ = 53₁₀`**

### 3. Why Computers Use Binary Internally

Computers use binary internally because electronic circuits and transistors reliably represent and distinguish two stable voltage states—ON (`1`) and OFF (`0`)—making storage, switching, and error resistance simple and dependable.
