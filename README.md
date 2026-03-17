# 🏆 SportsClaw — Sports Domain Framework for OpenClaw

<p align="center">
    <strong>Domain-specific AI agents for sports professionals.</strong>
</p>

<p align="center">
  <a href="https://github.com/suzano-ai/sportsclaw/actions"><img src="https://img.shields.io/github/actions/workflow/status/suzano-ai/sportsclaw/ci.yml?branch=main&style=for-the-badge" alt="CI status"></a>
  <a href="https://github.com/suzano-ai/sportsclaw/releases"><img src="https://img.shields.io/github/v/release/suzano-ai/sportsclaw?style=for-the-badge" alt="GitHub release"></a>
  <a href="https://github.com/suzano-ai/sportsclaw/blob/main/LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge" alt="MIT License"></a>
</p>

**SportsClaw** extends [OpenClaw](https://github.com/openclaw/openclaw) with sports domain templates and 40+ specialized skills. Create AI agents for performance coaching, sports analytics, training planning, and injury prevention in minutes.

No-code agent builder. Open-source foundation. No vendor lock-in. Everything runs on your infrastructure.

[GitHub](https://github.com/suzano-ai/sportsclaw) · [Docs](https://docs.sportsclaw.ai) · [Getting Started](#getting-started)

---

## What SportsClaw Does

**Create sports AI agents instantly:**

```bash
# 1. Create a performance coach agent
sportsclaw create sports/performance-coach --name "Coach AI"

# 2. Start a coaching session
sportsclaw run performance-coach

# 3. Enter athlete data (metrics, goals, training)

# 4. Agent responds with:
#    - Personalized training plan
#    - Performance analysis
#    - Injury risk assessment
#    - Recovery recommendations
```

**Sports templates included:**
- Performance Coach
- Sports Analyst
- Strength & Conditioning Coach
- Sports Medicine Advisor
- Nutrition Coach
- [Add more from community]

**40+ production-grade sports skills:**
- Performance: training plans, periodization, biomechanics
- Analytics: stats analysis, opponent scouting, video analysis
- Health: injury prevention, recovery, nutrition
- Psychology: mental training, motivation, team dynamics

**Professional-grade:**
- Privacy-preserving (local data processing)
- Team collaboration via OpenClaw
- Real-time analytics
- Multi-sport support

---

## Quick Start

### Requirements

- **Node.js** ≥22
- **pnpm** (npm/yarn also work)
- **OpenClaw** (SportsClaw extends it)

### Install

**One-line install (recommended)**

```bash
curl -fsSL https://raw.githubusercontent.com/suzano-ai/sportsclaw/main/install.sh | bash
```

**Manual install**

```bash
git clone https://github.com/suzano-ai/sportsclaw.git
cd sportsclaw
pnpm install
pnpm build
node apps/cli/dist/cli.js templates
```

### Create Your First Agent

```bash
# List available templates
sportsclaw templates

# Create a performance coach
sportsclaw create sports/performance-coach --name "My Coach AI"

# Start a session
sportsclaw run performance-coach

# Enter athlete metrics
> "Age: 22, Sport: Basketball, VO2max: 55ml/kg, Training goal: Spring tournament"

# Agent provides personalized plan
< "Personalized Training Plan (12 weeks)
   - Phase 1: Strength (4 weeks)
   - Phase 2: Hypertrophy (4 weeks)
   - Phase 3: Power & Sport-specific (4 weeks)
   - Recovery protocol: 48hr between high-intensity sessions"
```

### View Available Skills

```bash
# List all 40+ sports skills by category
sportsclaw skills list

# Get details about a skill
sportsclaw skills info biomechanics-analysis

# Install a new skill
sportsclaw skills install sport-specific-nutrition
```

---

## Architecture

Built on the same three-layer stack as MedClaw, adapted for sports:

```
┌─────────────────────────────────────────┐
│  Dashboard (React) — No-code UI          │
│  (Agent builder, analytics dashboard)    │
├─────────────────────────────────────────┤
│  CLI + Framework (@sportsclaw/framework)│
│  (Sessions, athlete data, state mgmt)    │
├─────────────────────────────────────────┤
│  OpenClaw Gateway                        │
│  (LLM routing, model selection)          │
├─────────────────────────────────────────┤
│  Sports Skills (40+)                     │
│  (Performance, analytics, health)        │
└─────────────────────────────────────────┘
```

---

## Roadmap

| Phase | Timeline | Status |
|-------|----------|--------|
| **Framework** | Mar 17-23 | 🔄 In progress (building from MedClaw scaffold) |
| **Sports templates** | Mar 24-30 | 📋 Planned |
| **Dashboard** | Apr 1-7 | 📋 Planned |
| **Public launch** | Apr 13 | 📋 Planned |

---

## Contributing

We welcome contributions! Coaches, athletes, sports scientists, and developers can all help.

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## License

MIT. See [LICENSE](LICENSE) for details.

---

**Built on the Claw framework. Same foundation as MedClaw, LawClaw, FinClaw, SportsClaw.**

Status: Early alpha (v0.1.0). Not medical or coaching advice.
