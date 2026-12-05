# System Profile

| Component | Specification |
| --- | --- |
| CPU Model & Cores | $(lscpu 2>/dev/null | awk -F: '/Model name/ {print $2; exit}' | xargs || uname -m) ($(nproc 2>/dev/null || echo "N/A") cores) |
| Total & Available RAM | $(free -h 2>/dev/null | awk '/Mem:/ {print $2 " total, " $7 " available"}' || echo "See commands_output.txt") |
| Primary Storage (Size & Type) | $(lsblk -d -o NAME,SIZE,TYPE,TRAN 2>/dev/null | grep -E "disk|nvme|sda" | head -n 1 || df -h / | tail -n 1) |
| Operating System & Kernel | $(uname -s -r -o) |

## Binary Number Representation

### Decimal 75 to Binary (Repeated Division by 2)
- `75 ÷ 2 = 37` remainder `1`
- `37 ÷ 2 = 18` remainder `1`
- `18 ÷ 2 = 9` remainder `0`
- `9 ÷ 2 = 4` remainder `1`
- `4 ÷ 2 = 2` remainder `0`
- `2 ÷ 2 = 1` remainder `0`
- `1 ÷ 2 = 0` remainder `1`
- Reading remainders from bottom to top gives **`1001011`**.

### Binary 110101 to Decimal (Positional Weights)
- `(1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)`
- `= (1 × 32) + (1 × 16) + (0 × 8) + (1 × 4) + (0 × 2) + (1 × 1)`
- `= 32 + 16 + 0 + 4 + 0 + 1 = 53`

Computers use binary internally because electronic circuits can reliably distinguish two stable states (such as high/low voltage or on/off) with high noise immunity.
