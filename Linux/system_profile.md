# Workstation Hardware & Number Systems Profile

## Part A: Workstation Hardware Profile

| Component | Specification | Command Used |
| :--- | :--- | :--- |
| **CPU Model & Core Count** | Intel(R) Core(TM) Ultra 5 226V (8 Cores) | `lscpu` |
| **Total RAM** | 7.6 GiB | `free -h` |
| **Total Storage & Disk Type** | 1 TB (`sdd`, WSL2 Virtual Disk) | `lsblk` |
| **OS & Kernel Version** | Ubuntu Linux (WSL2) — `6.18.58.1-microsoft-standard-WSL2` (`x86_64`) | `uname -a` |

---

## Part B: Number Systems Exercise

### 1. Convert Decimal `75` to Binary (Manual Division-by-2 Method)
* $75 \div 2 = 37$ remainder **$1$** (LSB)
* $37 \div 2 = 18$ remainder **$1$**
* $18 \div 2 = 9$ remainder **$0$**
* $9 \div 2 = 4$ remainder **$1$**
* $4 \div 2 = 2$ remainder **$0$**
* $2 \div 2 = 1$ remainder **$0$**
* $1 \div 2 = 0$ remainder **$1$** (MSB)

Reading remainders from bottom to top: **$75_{10} = 1001011_2$**

### 2. Convert Binary `110101` Back to Decimal (Positional Weights)
$$110101_2 = (1 \times 2^5) + (1 \times 2^4) + (0 \times 2^3) + (1 \times 2^2) + (0 \times 2^1) + (1 \times 2^0)$$
$$= 32 + 16 + 0 + 4 + 0 + 1 = \mathbf{53_{10}}$$

### 3. Why Computers Use Binary Internally
Computers use binary internally because digital electronic circuits (transistors) operate most reliably with two distinct voltage states—**OFF (`0`)** and **ON (`1`)**—which prevents signal noise and errors during data processing and storage.
