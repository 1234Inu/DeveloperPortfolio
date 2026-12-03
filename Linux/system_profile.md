# Workstation System Profile

**Student:** Inesh Tandon | **Roll No:** `2601660052`  
**Course:** CSE103 — Computer Fundamentals & Career Pathways  

## Hardware & Operating System Specifications

| Component | Specification |
| :--- | :--- |
| CPU Model Name & Cores | 11th Gen Intel(R) Core(TM) i5-1145G7 @ 2.60GHz (4 Cores / 8 Logical Processors on Dell Latitude 3420 host) |
| Total RAM & Available RAM | 8.00 GB DDR4 (7.74 GB usable on Windows 11 host; 1.9 GiB total / ~170–210 MiB free in Kali Linux VM — verify live via `free -h`) |
| Primary Storage Size & Type | 250 GB NVMe SSD (WD Blue SN570, 233 GB formatted OS drive) + 466 GB HDD (WDC WD5000LPSX-75A6WT0); Kali VM virtual disk `79 GB` (verify via `lsblk`) |
| OS Name & Kernel Version | Kali Linux 2026.2 (`kali-linux-2026.2-vmware-amd64`, x86_64) — run `uname -a` to record exact live kernel build |

> **Note:** Live command outputs captured directly on the Kali Linux terminal are stored in [`commands_output.txt`](./commands_output.txt).

---

## Binary Number Representation

### 1. Decimal to Binary Conversion: `75₁₀` → Binary

Divide `75` repeatedly by `2` and record each quotient and remainder until the quotient reaches `0`:

- `75 ÷ 2 = 37` remainder **1** (Least Significant Bit)
- `37 ÷ 2 = 18` remainder **1**
- `18 ÷ 2 = 9` remainder **0**
- `9 ÷ 2 = 4` remainder **1**
- `4 ÷ 2 = 2` remainder **0**
- `2 ÷ 2 = 1` remainder **0**
- `1 ÷ 2 = 0` remainder **1** (Most Significant Bit)

Reading the remainders from bottom to top:

$$75_{10} = 1001011_2$$

### 2. Binary to Decimal Conversion: `110101₂` → Decimal

Using the positional weight method (powers of `2` from right to left, starting at $2^0$):

| Bit Position | $2^5$ (32) | $2^4$ (16) | $2^3$ (8) | $2^2$ (4) | $2^1$ (2) | $2^0$ (1) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Binary Digit** | 1 | 1 | 0 | 1 | 0 | 1 |
| **Weighted Value** | 32 | 16 | 0 | 4 | 0 | 1 |

$$\text{Decimal Value} = (1 \times 2^5) + (1 \times 2^4) + (0 \times 2^3) + (1 \times 2^2) + (0 \times 2^1) + (1 \times 2^0) = 32 + 16 + 0 + 4 + 0 + 1 = 53_{10}$$

### 3. Why Computers Use Binary Internally

Computers use binary internally because digital hardware is built from millions of microscopic transistors that reliably represent two distinct voltage states—**ON (1)** and **OFF (0)**—which makes electronic computation fast, noise-tolerant, and unambiguous.
