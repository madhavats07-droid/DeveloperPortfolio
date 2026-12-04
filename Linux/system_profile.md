
# Linux System Profile

## 1. System Specifications

| Component | System Information |
|---|---|
| Operating System | Ubuntu 26.04.1 LTS |
| OS Codename | Resolute Raccoon |
| Environment | Windows Subsystem for Linux (WSL2) |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |
| Architecture | x86_64 |
| Processor | Intel Core i7-8665U @ 1.90 GHz |
| CPU Cores | 4 |
| CPU Threads | 8 |
| CPU Vendor | GenuineIntel |
| Virtualization | VT-x |
| Hypervisor | Microsoft |
| Total RAM | 3.7 GiB |
| Available RAM | 3.3 GiB |
| Swap Memory | 1.0 GiB |
| Physical Storage | 512 GB SSD |
| File System Environment | Linux on WSL2 |

## 2. Decimal-to-Binary Conversion

Convert decimal number 75 into binary.

**Step-by-step division by 2:**

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 / 2 | 37 | 1 |
| 37 / 2 | 18 | 1 |
| 18 / 2 | 9 | 0 |
| 9 / 2 | 4 | 1 |
| 4 / 2 | 2 | 0 |
| 2 / 2 | 1 | 0 |
| 1 / 2 | 0 | 1 |

Reading the remainders from bottom to top:

**75 (Decimal) = 1001011 (Binary)**

## 3. Binary-to-Decimal Conversion

Convert binary number 110101 into decimal.

Using positional weights:

| Binary Digit | Position | Calculation |
|---|---:|---:|
| 1 | 5 | 1 × 2^5 = 32 |
| 1 | 4 | 1 × 2^4 = 16 |
| 0 | 3 | 0 × 2^3 = 0 |
| 1 | 2 | 1 × 2^2 = 4 |
| 0 | 1 | 0 × 2^1 = 0 |
| 1 | 0 | 1 × 2^0 = 1 |

Adding all values:

32 + 16 + 0 + 4 + 0 + 1 = 53

**110101 (Binary) = 53 (Decimal)**

## 4. Explanation of Binary Representation

Binary is a number system that uses only two digits:

- 0 (Zero)
- 1 (One)

It is also called the Base-2 number system.

Computers use binary representation because digital electronic circuits work with two basic states:

- 0 represents OFF or LOW.
- 1 represents ON or HIGH.

Each binary digit is called a bit.

Every position in a binary number represents a power of 2, starting from 2^0 on the right.

For example:

1101 (Binary)

= (1 × 2^3) + (1 × 2^2) + (0 × 2^1) + (1 × 2^0)

= 8 + 4 + 0 + 1

= 13 (Decimal)

Binary representation is fundamental to computer operations, data storage, processing, memory management, and digital communication.

---

**Document:** Linux System Profile  
**Environment:** Ubuntu 26.04.1 LTS on WSL2  
**Purpose:** Linux and Computer Fundamentals Practical Documentation
