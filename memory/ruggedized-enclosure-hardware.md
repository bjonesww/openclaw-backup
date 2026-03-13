# Ruggedized Enclosure - Edge Camera Monitoring Hardware
## Prepared for: Leadership Review

### Project Overview
Hardware stack for a remote AI-enabled camera deployment (camera + networking + power + enclosure)

---

### 1. Camera Options

| Tier | Model | Approx Price | Supplier |
|------|-------|--------------|----------|
| Good | Hikvision DS‑2CD2T86G2‑4I | $250 – $400 | Amazon / B&H |
| Better | Axis P3265-V | $550 – $700 | Arrow / DigiKey |
| Best | Bosch Flexidome 8000i | $900 – $1,100 | Bosch Direct / Distributor |

**Notes:** Hikvision provides strong value but may be restricted in government / NDAA-compliant environments. Axis and Bosch are enterprise-grade, NDAA-compliant options.

---

### 2. Industrial Network Switch

| Tier | Model | Approx Price | Supplier |
|------|-------|--------------|----------|
| Good | TRENDnet TI-G50 | $85 – $120 | Amazon |
| Better | Cisco IE-5000-5S | $250 – $350 | CDW / Arrow |
| Best | Ubiquiti EdgeSwitch 5XP | $180 – $220 | Ubiquiti |

**Notes:** Cisco IE series is ruggedized for industrial environments. Ubiquiti offers strong value but less formal enterprise support.

---

### 3. Cellular Gateway (Backhaul Connectivity)

| Tier | Model | Approx Price | Supplier |
|------|-------|--------------|----------|
| Good | Digi IX30 | $350 – $450 | DigiKey |
| Better | Cradlepoint IBR900 | $500 – $700 | Amazon / CDW |
| Best | Sierra Wireless AirLink RX55 | $650 – $800 | Arrow |

**Notes:** Support LTE/5G failover and remote device management. Cradlepoint is widely used in enterprise field deployments.

---

### 4. Environmental Enclosure

| Tier | Model | Approx Price | Supplier |
|------|-------|--------------|----------|
| Good | Bud Industries NBF-32018 | $120 – $160 | DigiKey |
| Better | Hammond 1418N4X | $180 – $250 | Amazon / Mouser |
| Best | Rittal TopTherm | $350 – $450 | Arrow |

**Notes:** NEMA-rated enclosures protect hardware from weather and dust. Higher tiers include thermal management.

---

### 5. Power & PoE Injection

| Tier | Model | Approx Price | Supplier |
|------|-------|--------------|----------|
| Good | TP-Link TL-PoE150S | $25 – $35 | Amazon |
| Better | Ubiquiti PoE-48-500W | $80 – $100 | Ubiquiti |
| Best | Cisco AIR-PWR-INJ4 | $120 – $150 | Cisco / CDW |

---

### 6. Surge Protection

| Tier | Model | Approx Price | Supplier |
|------|-------|--------------|----------|
| Good | Citel DS51-120L | $40 – $60 | DigiKey |
| Better | ITW Lineman TGGL-1P | $80 – $110 | Grainger |
| Best | Raycap DC6-48-60-5-8 | $150 – $200 | Raycap |

---

### Estimated System Cost

| Tier | Total Hardware Cost |
|------|---------------------|
| Good | ~$900 – $1,100 |
| Better | ~$1,500 – $1,900 |
| Best | ~$2,400 – $2,800 |

---

### Recommended Configuration (Balanced Performance)

**Estimated Hardware Cost: ~$1,980**

| Component | Model | Price |
|-----------|-------|-------|
| Camera | Axis P3265-V | ~$600 |
| Switch | Cisco IE-5000-5S | ~$300 |
| Cellular Gateway | Cradlepoint IBR900 | ~$550 |
| Enclosure | Hammond 1418N4X | ~$200 |
| PoE | Ubiquiti PoE-48-500W | ~$90 |
| Surge Protection | ITW Lineman TGGL-1P | ~$90 |
| Cables / Misc | — | ~$150 |

**Total Hardware Cost: ~$1,980**

---

### Financial Opportunity

If deployed as part of a $10,000 solution package:
- Hardware cost: ~$2,000
- Gross margin: ~$8,000

This leaves room for:
- Installation labor
- Software (AI analytics / monitoring)
- Cellular service
- Maintenance contracts

---

*Last updated: 2026-03-12*
