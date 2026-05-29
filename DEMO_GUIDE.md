# Snowflake + Microsoft Azure — APJ Demo Guide

> **Field guide for Snowflake SEs / AEs** presenting the Snowflake + Azure Better Together story in APJ.
> Account: **demo43** (YFB94191) | Region: AWS ap-southeast-2 (demo env)

---

## Overview

| Audience | Depth | Time |
|----------|-------|------|
| CxO / executive sponsor | High-level value, customer stories, competitive | 15 min |
| VP / Director (data, analytics, AI) | Capability + architecture overview | 30 min |
| Technical (architect, data engineer, BI lead) | Full notebook demos + objection handling | 60 min |

**Core message**: Snowflake and Microsoft are deeply integrated partners on Azure — not competitors.
Snowflake enhances OneLake, enables AI on your data, and governs Power BI — all without data movement.

---

## Pre-Demo Setup Checklist

Complete these **before the meeting starts**. Target: 5 minutes of prep.

- [ ] Run `01_setup.sql` in demo43 (Snowsight → Worksheets, ~3 min to complete)
- [ ] Open Snowflake Notebooks in demo43:
  - `02_onelake_iceberg.ipynb` — OneLake & Iceberg
  - `03_cortex_ai_agents.ipynb` — Cortex AI & Agents
  - `04_powerbi_analytics.ipynb` — Power BI & Semantic Views
- [ ] Open Power BI Desktop with Snowflake connector pre-configured to demo43
- [ ] Open Microsoft Teams (for Cortex Agents integration slide)
- [ ] Open slide deck on secondary screen — keep it as backup, lead with live demo
- [ ] Verify `AZURE_DEMO_WH` is running (`SHOW WAREHOUSES;` — status = STARTED)
- [ ] Close unnecessary browser tabs — keep Snowsight clean

**If setup fails**: The notebooks are self-contained with `LIMIT` clauses — worst case,
walk through cells without executing. The story still lands.

---

## Track 1: OneLake & Iceberg Interoperability

**Notebook**: `02_onelake_iceberg.ipynb`
**Time**: 10–15 min
**Best for**: Data architects, platform teams, cloud migration projects, Azure-first organisations

### Opening Hook

> *"UHG — UnitedHealth Group — unified their entire analytics estate on Snowflake + Microsoft Fabric
> via Apache Iceberg. Petabytes of healthcare data. Zero data duplication. Zero ETL.
> Let me show you how that works."*

### Talking Points

**The architecture problem**: Most organisations end up with data in Snowflake AND OneLake, and spend
engineering cycles moving data between them. Iceberg eliminates that completely.

**Iceberg as the bridge**:
- Snowflake writes Iceberg → OneLake; Power BI and Fabric read it via Direct Lake
- Fabric manages Iceberg → Snowflake reads via Catalog Linked Database
- One copy of data, two engines, zero movement

**Open standard, no lock-in**:
- Apache Iceberg is vendor-neutral (unlike Delta Lake, which is Databricks-proprietary)
- KT Corporation evaluated Databricks and chose Snowflake + Azure for cost, governance, and openness
- CelcomDigi migrated from Cloudera to Snowflake on Azure — Iceberg preserved their existing Fabric investments

**Westpac ADAPT**: Multi-cloud architecture on Azure — Snowflake as the compute layer over OneLake data.

### Demo Steps

| Cell | What to say | Expected output |
|------|-------------|-----------------|
| Cell 1 (markdown) | "Here's the architecture — notice data only lives in OneLake once" | Architecture diagram renders |
| Cell 4 (SQL) | "This is the External Volume DDL — three lines to point Snowflake at OneLake" | SHOW EXTERNAL VOLUMES output |
| Cell 5 (SQL) | "Once configured, Iceberg tables look identical to regular Snowflake tables" | Product catalog rows |
| Cell 7 (SQL) | "And this is what querying a Catalog Linked Database looks like — same SQL, data stays in Fabric" | Transaction + product join |
| Cell 9 (SQL) | "Here's the wow moment — three industries, one query" | **Retail / Financial / Aviation row counts** |
| Cell 11 (SQL) | "Governance layer — every table, lineage, classification" | INFORMATION_SCHEMA table list |

### Wow Moment

Run **Cell 9** — the three-industry UNION ALL query. Pause after it returns.

> *"Three industries, three schemas, one query — under a second.
> That's Retail from Coles, Financial from Westpac, Aviation from IndiGo —
> all in the same Snowflake account, governed by the same policies."*

### Objection Handling

| Objection | Response |
|-----------|----------|
| "We already have Microsoft Fabric" | "Snowflake enhances Fabric — it's bi-directional. Fabric manages the Iceberg files; Snowflake provides enterprise compute, Cortex AI, and cross-cloud joins. They're better together." |
| "Why not just Databricks?" | "KT Corporation benchmarked both. They chose Snowflake + Azure for governance, Iceberg openness, and price-performance. Databricks Delta Lake is proprietary — Iceberg is open." |
| "Our data team is Azure-native, they don't know Snowflake" | "Snowflake sits inside Azure Marketplace — same billing, same portal, same Entra ID. Your team uses SQL they already know." |

---

## Track 2: Cortex AI & Agents

**Notebook**: `03_cortex_ai_agents.ipynb`
**Time**: 15–20 min
**Best for**: CDO, AI/ML teams, business unit leaders, anyone asking "how do we use AI on our data?"

### Opening Hook

> *"Westpac mortgage bankers needed to cut campaign journey time from 18 hours to seconds.
> They did it with Cortex AI — running entirely inside Snowflake, on Azure.
> Their data never left the platform. Let me show you how."*

### Talking Points

**AI runs inside Snowflake — not alongside it**:
- Cortex Complete, Search, Analyst, and Agents all execute within the Snowflake platform
- No data sent to Azure OpenAI directly — Snowflake manages the model calls with governance and audit trail
- Critical for ANZ financial services and healthcare: data sovereignty, APRA, privacy regulations

**Three AI capabilities, one platform**:
1. **Cortex Search** — unstructured data at scale. SA Health: 74M clinical notes, 80B embedding tokens
2. **Cortex Analyst** — natural language to SQL. Westpac: 5,000 mortgage bankers self-serve, no SQL
3. **Cortex Agents** — orchestrated workflows. IndiGo AskPRISM: D-1 to D+0 real-time flight ops

**Microsoft integration — meet users where they work**:
- Microsoft Teams: Snowflake Cortex Agent App (GA in Teams App Store)
- M365 Copilot: Snowflake Managed MCP Server
- Azure AI Foundry: MCP Protocol (pro-code multi-agent)
- Copilot Studio: low-code Snowflake MCP Connector
- Domino's DARIA: Snowflake Intelligence via MS Teams for franchisees — live by end 2026

### Demo Steps

| Cell | What to say | Expected output |
|------|-------------|-----------------|
| Cell 4 (Python) | "Cortex COMPLETE classifies customer feedback — no model to manage" | Feedback + AI category per row |
| Cell 6 (Python) | "This is the Cortex Analyst request payload — business user asks a question in English" | JSON payload printed |
| Cell 7 (SQL) | "Cortex COMPLETE over aviation incidents — one-line SQL, AI summary in the result set" | Flight incidents + AI summary |
| Cell 9 (Python) | "This is the Agent tool spec — Search for unstructured, Analyst for structured" | Agent config + integration channels |
| Cell 10 (SQL) | "Sentiment score AND extracted answer — in one query, under a second" | Feedback + score + complaint topic |
| Cell 12 (Python) | "Four Microsoft entry points — same Snowflake data, every Microsoft tool" | Integration matrix printed |

### Wow Moment

Run **Cell 7** (Cortex Complete on flight incidents) live.

> *"Watch this — I'm calling an LLM inside a SQL query.
> No API key, no separate service, no data leaving Snowflake.
> The AI summary is just another column. That's Cortex."*

If the audience is M365-heavy, pivot to the Cell 12 integration matrix and say:

> *"Your users are already in Teams, Copilot, and Excel.
> Snowflake Cortex plugs in via MCP — one connector, every Microsoft surface."*

### Objection Handling

| Objection | Response |
|-----------|----------|
| "We use Azure OpenAI directly" | "Cortex wraps AOAI and adds governance, grounding, and audit trail. Your data never leaves Snowflake — AOAI processes a prompt, not your raw data. APRA and privacy regulations require this." |
| "Microsoft Copilot already does this" | "Copilot without grounded data hallucinates. Cortex Analyst uses your semantic model — it only returns answers the data can support. That's the difference for regulated industries." |
| "Our AI team wants to use their own models" | "Cortex supports BYO models via SPCS. You can run HuggingFace or fine-tuned models inside Snowflake — same governance, same SQL interface." |

---

## Track 3: Power BI & Semantic Views Analytics

**Notebook**: `04_powerbi_analytics.ipynb`
**Time**: 10–15 min
**Best for**: Analytics teams, BI leads, Finance / Operations stakeholders

### Opening Hook

> *"KT Corporation migrated from Vertica to Snowflake on Azure + Power BI.
> They evaluated Databricks. They chose Snowflake.
> The reason? Governance, openness, and price-performance.
> And their Power BI reports got faster, not slower."*

### Talking Points

**Semantic Views — the governed semantic layer**:
- Define `total_revenue`, `loan_approval_rate`, `on_time_rate` once in Snowflake
- Power BI DirectQuery, Cortex Analyst NL queries, and raw SQL all use the same definition
- No more metric drift between Finance's Power BI and the data team's dbt model
- ASB Bank: Power BI is the primary BI tool, backed by Snowflake Semantic Views

**Three Power BI connection modes**:
- **DirectQuery**: real-time, RLS enforced via Entra ID SSO, large datasets — Coles store dashboards
- **Import**: fastest report performance, incremental refresh — monthly financial summaries
- **Direct Lake**: Snowflake writes Iceberg to OneLake → Power BI reads at in-memory speed — KT Corp

**RLS inherited automatically**:
- Row Access Policy on Snowflake table
- Power BI DirectQuery passes Entra ID identity → Snowflake CURRENT_USER()
- Regional manager sees only their region — in Power BI, SQL, and exports

### Demo Steps

| Cell | What to say | Expected output |
|------|-------------|-----------------|
| Cell 4 (SQL) | "Three lines to define a semantic view — this IS your BI semantic layer" | Semantic view created |
| Cell 5 (SQL) | "Same SQL that Power BI DirectQuery sends automatically when a user filters a visual" | Retail KPI rows for Australia |
| Cell 7 (SQL) | "Banking KPIs — mortgage portfolio, deposits, approval rate — all in one governed view" | Banking analytics rows |
| Cell 9 (SQL) | "Aviation — on-time rate, cargo, flights — same pattern, three industries" | Flight analytics rows |
| Cell 11 (SQL) | "Row Access Policy — Power BI inherits this. No duplicate security configuration." | Current user + role |
| Cell 13 (Python) | "Connection mode decision guide — which to use when" | Decision matrix printed |

### Wow Moment

Run **Cell 4** (create semantic view) then immediately **Cell 5** (query it).

> *"I just defined total_revenue, avg_basket_size, and transaction_count.
> Now I can query them — and so can Power BI, and so can a mortgage banker
> asking in plain English via Cortex Analyst.
> One definition. Three surfaces. Zero drift."*

### Objection Handling

| Objection | Response |
|-----------|----------|
| "We use Synapse Analytics / Fabric for analytics workloads" | "Snowflake and Fabric are complementary. OneLake is the storage; Snowflake is the compute and governance layer. Power BI can query both — pick the best engine per workload." |
| "Our Power BI team doesn't want to learn Snowflake" | "They don't have to. Semantic Views surface as a standard SQL connection. DirectQuery works out of the box. Cortex Analyst means they can type a question instead of writing DAX." |
| "We already invested in our Power BI Premium capacity" | "Snowflake doesn't replace it — it enhances it. Your Premium capacity still runs the reports; Snowflake handles the compute, storage, and governance behind the scenes." |

---

## Industry Quick-Reference

| Industry | Customer Reference | Key Proof Point | Demo Track | Primary Use Case |
|----------|--------------------|-----------------|------------|-----------------|
| **Retail** | Coles, Domino's | 10 min vs 3 hr data refresh | 1 + 2 + 3 | Analytics modernisation + AI agents |
| **Financial Services** | Westpac, ASB Bank | Campaign journeys: 18 hours → seconds | 2 + 3 | AI agents + governed Power BI |
| **Telco** | KT Corporation, CelcomDigi | Vertica/Cloudera → Azure Snowflake | 1 + 3 | Platform migration + BI |
| **Aviation / Logistics** | IndiGo, DHL | D-1 → D+0 real-time ops reporting | 1 + 2 | Real-time ops + Cortex AI |
| **Healthcare** | South Australia Health | 74M clinical notes searched | 2 | Cortex Search at scale |

---

## Competitive Positioning: Snowflake vs Databricks on Azure

> **Positioning note**: Lead with Snowflake + Azure value first. Raise Databricks only if the customer brings it up — never make it the centrepiece.

| Dimension | Snowflake + Azure | Databricks on Azure |
|-----------|------------------|---------------------|
| **Table format** | Apache Iceberg (open standard) | Delta Lake (proprietary default) |
| **OneLake integration** | Native bi-directional via Iceberg | Limited; requires Delta-to-Iceberg conversion |
| **Governance** | Unified Horizon — masking, RAP, classification, lineage | Fragmented across Unity Catalog and workspace |
| **AI / ML** | Cortex AI fully managed, in-platform, governed | Requires separate MLflow + external serving infra |
| **Power BI** | DirectQuery + Semantic Views + Direct Lake | DirectQuery only; no governed semantic layer |
| **Pricing model** | Transparent credits; no platform tax | 'Innovation tax' on ML/AI workloads |
| **Customer proof** | KT Corp chose Snowflake over Databricks | — |

**Key message to use in the room**:

> *"You can achieve the open lakehouse vision on Azure today — with Snowflake + OneLake +
> Apache Iceberg. No Databricks required. Open format, open storage, governed by Snowflake Horizon."*

---

## Useful Links

| Resource | URL |
|----------|-----|
| OneLake + Iceberg Quickstart | https://www.snowflake.com/en/developers/guides/getting-started-with-iceberg-in-onelake/ |
| Cortex Agents for MS Teams / M365 Copilot | https://www.snowflake.com/en/developers/guides/getting-started-with-the-microsoft-teams-and-365-copilot-cortex-app/ |
| Cortex MCP for Copilot Studio | https://github.com/sfc-gh-mmarzillo/cortex-mcp-copilot-studio |
| Azure AI Foundry + Snowflake MCP | https://www.snowflake.com/en/developers/guides/getting-started-with-ai-foundry-and-the-snowflake-managed-mcp/ |
| Submit a Microsoft Win Story | (see internal APJ deck for link) |

---

## Demo Timing Guide

### 15-Minute Executive Demo
1. Slide: Better Together overview (2 min)
2. Track 1: Cell 9 only — three-industry query (2 min)
3. Track 2: Cell 7 — Cortex Complete live (3 min) + integration matrix (2 min)
4. Track 3: Cell 4+5 — create + query semantic view (3 min)
5. Wrap + customer stories (3 min)

### 30-Minute Standard Demo
- Full Track 2 (Cortex AI) — 15 min
- Track 3 highlights: semantic views + RLS (10 min)
- Track 1: architecture + Cell 9 wow moment (5 min)

### 60-Minute Deep-Dive
- Run all three notebooks end-to-end
- Add time for Q&A between tracks
- Show Power BI Desktop connected live to demo43 (bonus)

---

*Last updated: May 2026 | Demo account: demo43 (YFB94191) | Owner: APJ SE Team*
