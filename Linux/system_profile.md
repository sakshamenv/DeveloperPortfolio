# Ubuntu workstation profile

| Component | Specification |
| --- | --- |
| CPU | 13th Gen Intel Core i5-13420H |
| Cores | 6 cores and 12 logical CPUs exposed to WSL 2 |
| RAM | 7.6Gi total, 7.0Gi available |
| Primary storage | 1.024 TB SSD on Windows, with a 1 TiB virtual root disk in Ubuntu |
| Operating system | Ubuntu 26.04.1 LTS on WSL 2 |
| Kernel | 6.18.58.1-microsoft-standard-WSL2 (x86_64) |

I read the processor layout with `lscpu`, memory with `free -h`, disk capacity with `lsblk` and the kernel with `uname -a`. The Ubuntu release comes from `/etc/os-release`. Windows `Get-PhysicalDisk` identifies the physical SSD because WSL exposes a virtual disk.

## Binary Number Representation

### Decimal 75 to binary

| Division | Quotient | Remainder |
| --- | ---: | ---: |
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Each remainder gives the lowest bit of the current number. Reading upwards gives **75₁₀ = 1001011₂**. The set bits add up to 64 + 8 + 2 + 1 = 75.

### Binary 110101 to decimal

From right to left, the place values double at each step.

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
| --- | --- | --- | --- | --- | --- | --- |
| Weight | 2⁵ | 2⁴ | 2³ | 2² | 2¹ | 2⁰ |
| Contribution | 32 | 16 | 0 | 4 | 0 | 1 |

**110101₂ = 32 + 16 + 0 + 4 + 0 + 1 = 53₁₀.**

Computers use binary because digital circuits can reliably distinguish two voltage ranges and represent them as 0 and 1.
