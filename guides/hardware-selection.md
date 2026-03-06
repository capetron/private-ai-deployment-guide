# Hardware Selection Guide for Private AI Deployment

## GPU Selection

### NVIDIA Consumer GPUs

| GPU | VRAM | Max Model Size | Approx Price | Best For |
|-----|------|---------------|-------------|----------|
| RTX 4060 Ti 16GB | 16 GB | 7-8B (FP16) or 13B (Q4) | $450 | Personal use, development |
| RTX 4090 | 24 GB | 13B (FP16) or 34B (Q4) | $1,600 | Small team (5-10 users) |
| RTX 5090 | 32 GB | 22B (FP16) or 70B (Q4) | $2,000 | Department (10-30 users) |

### NVIDIA Professional GPUs

| GPU | VRAM | Max Model Size | Approx Price | Best For |
|-----|------|---------------|-------------|----------|
| RTX A4000 | 16 GB | 7-8B (FP16) | $1,000 | Development, testing |
| RTX A6000 | 48 GB | 34B (FP16) or 70B (Q5) | $4,500 | Department production |
| A100 80GB | 80 GB | 70B (FP16) | $15,000 | Enterprise production |
| H100 80GB | 80 GB | 70B (FP16), best perf | $30,000 | High-throughput enterprise |

### AMD GPUs

| GPU | VRAM | Max Model Size | Approx Price | Notes |
|-----|------|---------------|-------------|-------|
| RX 7900 XTX | 24 GB | 13B (FP16) or 34B (Q4) | $900 | Budget option, ROCm required |
| Instinct MI210 | 64 GB | 34B (FP16) | $5,000 | Professional AMD option |
| Instinct MI300X | 192 GB | 70B+ (FP16) | $15,000+ | Enterprise AMD |

### Apple Silicon

| Chip | Unified Memory | Max Model Size | System Price | Notes |
|------|---------------|---------------|-------------|-------|
| M4 Pro (24GB) | 24 GB | 13B (FP16) or 34B (Q4) | $2,000 | Good efficiency, limited throughput |
| M4 Max (64GB) | 64 GB | 34B (FP16) or 70B (Q5) | $3,500 | Excellent for single-user |
| M4 Ultra (192GB) | 192 GB | 70B+ (FP16) | $7,000+ | Multi-user capable, power efficient |

## System Configurations

### Entry Level (~$3,000)

- CPU: AMD Ryzen 7 7700X or Intel i7-13700K
- RAM: 64 GB DDR5
- GPU: NVIDIA RTX 4090 24GB
- Storage: 2 TB NVMe SSD
- PSU: 850W 80+ Gold
- Users: 5-10 concurrent

### Mid-Range (~$8,000)

- CPU: AMD Ryzen 9 7950X or Intel i9-14900K
- RAM: 128 GB DDR5
- GPU: NVIDIA RTX A6000 48GB
- Storage: 4 TB NVMe SSD (RAID 0 for model loading speed)
- PSU: 1000W 80+ Platinum
- Network: 10 Gbps NIC
- Users: 20-50 concurrent

### Enterprise (~$50,000+)

- CPU: AMD EPYC 9474F or Intel Xeon w9-3495X
- RAM: 256-512 GB DDR5 ECC
- GPU: 2-4x NVIDIA A100 80GB (NVLink)
- Storage: 8 TB NVMe SSD + NAS for model archive
- PSU: 2000W redundant
- Network: 100 Gbps InfiniBand (inter-GPU) + 25 Gbps Ethernet
- Users: 100-500 concurrent

## Sizing Formula

**Minimum VRAM needed** = (Model Parameters x Bytes per Parameter) / Quantization Factor

| Parameters | FP16 (2 bytes) | Q8 (1 byte) | Q4 (0.5 bytes) |
|-----------|----------------|-------------|----------------|
| 7B | 14 GB | 7 GB | 3.5 GB |
| 13B | 26 GB | 13 GB | 6.5 GB |
| 34B | 68 GB | 34 GB | 17 GB |
| 70B | 140 GB | 70 GB | 35 GB |

**Add 2-4 GB** for KV-cache (context window) overhead per concurrent user at long context lengths.

---

*Guide by [Petronella Technology Group](https://petronellatech.com). For hardware procurement and deployment, contact 919-348-4912.*
