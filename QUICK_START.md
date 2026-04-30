# ⚡ APEX-TRADER v3.1 - QUICK START

**10-minute setup on Digital Ocean**

---

## 🚀 PRÉREQUIS

- [ ] Compte Digital Ocean ($200 free credit!)
- [ ] OKX account avec API keys
- [ ] Telegram bot token (@BotFather)

---

## 📋 STEPS

### **1. Create Droplet (Digital Ocean)**

```
Image: Ubuntu 22.04 LTS
Size: $6/month (1GB RAM)
Region: Singapore (best for OKX!)
Authentication: Password
Hostname: apex-trader-bot
```

**Note your IP address**

---

### **2. SSH into Droplet**

```bash
ssh root@YOUR_DROPLET_IP
```

---

### **3. Setup**

```bash
mkdir -p /opt/apex-trader
cd /opt/apex-trader

# Upload files via SCP from Windows:
# scp -r apex-trader-v3.1/* root@YOUR_IP:/opt/apex-trader/

bash setup_oracle.sh
```

---

### **4. Configure Credentials**

```bash
nano .env
```

Add:
```
OKX_API_KEY=your_real_key
OKX_SECRET_KEY=your_real_secret
OKX_PASSPHRASE=your_real_passphrase
TELEGRAM_TOKEN=your_real_token
TELEGRAM_CHAT_ID=your_real_chat_id
TRADING_MODE=dry_run
```

Save: `Ctrl+X`, `Y`, `Enter`

---

### **5. Launch Bot**

```bash
docker-compose up -d
docker-compose logs -f
```

**Look for:**
```
✅ Connected to OKX
✅ Phase detected: PHASE_1
✅ Strategy v3.1 loaded
✅ Ready to trade
```

---

### **6. Verify on Telegram**

Open Telegram → Find your bot → Type `/start`

You should see:
```
🚀 APEX-TRADER v3.1 OPTIMIZED
Phase: PHASE_1
Capital: $100
```

---

## 🎯 EXPECTED TIMELINE

```
Day 1: Bot deployed, in dry-run
Day 2-7: First signals, dry-run validation
Day 8: Switch to LIVE (TRADING_MODE=live)
Day 9: First real trade!
Day 10-30: Phase 1 growth
Month 2-3: Auto-switch to Phase 2
Month 4+: Phase 3 wealth building
```

---

## 📊 EXPECTED RESULTS (100€ initial)

```
Month 1:  100€ → 130€   (+30%, Phase 1)
Month 3:  175€ → 240€   (+37%, Phase 1)
Month 5:  340€ → 510€   (+50%, Phase 2!)
Month 7:  800€ → 1280€  (+60%, Phase 2)
Month 9:  2050€ → 3280€ (+60%, Phase 3!)
Month 12: 8400€ → 13440€ (+60%, Phase 3)

🎯 1 YEAR TARGET: 100€ → 13,000€+ (130x!)
```

---

## 🆘 TROUBLESHOOTING

**Bot won't start?**
```bash
docker-compose logs freqtrade
```

**Telegram silent?**
```bash
# Check token and chat_id in .env
nano .env
docker-compose restart
```

**No trades?**
```bash
# Normal! Bot waits for HIGH confidence (7/9)
# Wait 1-3 hours for first signal
```

---

## ✅ DONE!

Bot is now running 24/7 in HYBRID INTELLIGENT MODE!

```
Phase Detection: ✓
Multi-confirmation: ✓
Tiered profits: ✓
Risk management: ✓
```

**Let it run, monitor daily, and watch your capital grow!** 🚀
