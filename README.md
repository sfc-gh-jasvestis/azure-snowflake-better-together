# Snowflake + Microsoft Azure — APJ Better Together Demo

Enterprise analytics, AI, and lakehouse interoperability powered by Snowflake on Azure — from raw multi-industry data to intelligent Cortex Agents in minutes.

## Architecture

A multi-industry demo built on **Snowflake** (Cortex Search, Cortex Analyst, Cortex Agents, Semantic Views, Iceberg) and **Microsoft Azure** (OneLake, Microsoft Fabric, Power BI, M365 Copilot, Azure AI Foundry, Copilot Studio).

```mermaid
flowchart LR
    subgraph Azure
        OL[OneLake / ADLS2]
        PBI[Power BI]
        COP[M365 Copilot / Teams]
        AIF[Azure AI Foundry]
        CS[Copilot Studio]
    end
    subgraph Snowflake
        ICE[Iceberg Tables]
        SF[Snowflake Tables]
        SRCH[Cortex Search]
        ANL[Cortex Analyst]
        AGT[Cortex Agents]
        SV[Semantic Views]
    end
    OL <-->|"Zero-copy Iceberg"| ICE
    SF --> SRCH
    SF --> ANL
    SRCH --> AGT
    ANL --> AGT
    AGT -->|"MCP"| COP
    AGT -->|"MCP"| AIF
    AGT -->|"MCP"| CS
    SV --> PBI
```

## Snowflake Capabilities

| Capability | Implementation |
|-----------|----------------|
| Iceberg Tables | Bi-directional read/write with Microsoft OneLake via ADLS2 External Volume |
| Cortex Search | Customer feedback (Retail), Loan notes (Financial), Incident reports (Aviation) |
| Cortex Analyst | Natural language queries over Semantic Views — no SQL required |
| Cortex Agents | Orchestrated AI combining Search + Analyst + LLM reasoning |
| Semantic Views | Governed metric layer for Retail, Financial, and Aviation KPIs |
| Cortex Complete | LLM summarization and extraction (`snowflake-arctic`) |

## Microsoft Azure Services

| Service | Role in Demo |
|---------|--------------|
| Microsoft OneLake | Bi-directional Iceberg storage — zero-copy, no ETL |
| Microsoft Fabric | Catalog Linked Database integration via REST catalog API |
| Power BI | Last-mile analytics via DirectQuery, Import, and Direct Lake modes |
| M365 Copilot / Teams | Cortex Agents embedded via Snowflake Cortex Agent App |
| Azure AI Foundry | Pro-code multi-agent orchestration via Snowflake MCP Server |
| Copilot Studio | Low-code agent builder connected to Snowflake MCP |

## Personas

| Persona | Role | Key Questions |
|---------|------|---------------|
| **Priya Sharma** | Chief Data Officer | How do I unify our data estate across Snowflake and Azure without ETL? |
| **James Nguyen** | VP Analytics | Can I give my Power BI users real-time governed data? |
| **Aiko Tanaka** | Head of AI/ML | How do I ground Copilot in our enterprise data with governance? |

## Data

| Schema | Table | Rows | Industry Scenario |
|--------|-------|------|-------------------|
| RETAIL | STORES | 10 | Coles supermarkets + Domino's QSR (AU/NZ) |
| RETAIL | PRODUCTS | 20 | Grocery & QSR product catalog |
| RETAIL | CUSTOMERS | 20 | Loyalty members |
| RETAIL | TRANSACTIONS | 25 | In-store, online, app purchases |
| RETAIL | CUSTOMER_FEEDBACK | 20 | Unstructured feedback for Cortex Search |
| FINANCIAL | BRANCHES | 8 | Westpac + ASB Bank branches (AU/NZ) |
| FINANCIAL | CUSTOMERS | 20 | Retail, business, private wealth |
| FINANCIAL | ACCOUNTS | 25 | Savings, mortgages, business accounts |
| FINANCIAL | TRANSACTIONS | 30 | Credits, debits, transfers |
| FINANCIAL | LOAN_APPLICATIONS | 20 | Mortgage & business loans with notes |
| AVIATION | AIRCRAFT | 10 | IndiGo + DHL fleet (APJ routes) |
| AVIATION | FLIGHTS | 25 | DEL, BOM, SIN, SYD, NRT routes |
| AVIATION | CARGO | 20 | DHL cargo shipments |
| AVIATION | CREW | 15 | Pilots, cabin, ground crew |
| AVIATION | FLIGHT_INCIDENTS | 20 | Unstructured incident reports for Cortex Search |

## Build Instructions

### Prerequisites
- Snowflake account with ACCOUNTADMIN access (Azure region recommended)
- Cortex AI enabled (Cortex Search, Cortex Complete, Cortex Analyst)
- Warehouse: `AZURE_DEMO_WH` (created by `00_setup.sql`)

### Deployment

```bash
# Execute SQL files in order (using Snowflake CLI)
snow sql -f snowflake/00_setup.sql -c <your-connection>
snow sql -f snowflake/01_retail.sql -c <your-connection>
snow sql -f snowflake/02_financial.sql -c <your-connection>
snow sql -f snowflake/03_aviation.sql -c <your-connection>
snow sql -f snowflake/04_cortex_search.sql -c <your-connection>
snow sql -f snowflake/05_semantic_views.sql -c <your-connection>
```

Or paste each file directly into a Snowflake Snowsight worksheet.

### Upload Notebooks to Snowflake

```bash
# Using Cortex CLI (or Snowflake CLI)
cortex artifact create notebook "Snowflake+Azure OneLake & Iceberg" notebooks/02_onelake_iceberg.ipynb
cortex artifact create notebook "Snowflake+Azure Cortex AI & Agents" notebooks/03_cortex_ai_agents.ipynb
cortex artifact create notebook "Snowflake+Azure Power BI Analytics" notebooks/04_powerbi_analytics.ipynb
```

The notebooks will appear in **Snowsight → Projects → Notebooks**.

### Upload Semantic Model YAML

```bash
# Upload the Cortex Analyst semantic model
snow sql -q "PUT file://retail_sales_semantic_model.yaml @SNOWFLAKE_AZURE_DEMO.RETAIL.SEMANTIC_MODELS" -c <your-connection>
```

## Demo Tracks

### Track 1 — OneLake & Iceberg Interoperability (`02_onelake_iceberg.ipynb`)
Bi-directional Iceberg between Snowflake and Microsoft OneLake. No ETL, no data duplication. Reference: UHG unified Snowflake + Microsoft Fabric via Apache Iceberg.

### Track 2 — Cortex AI & Agents (`03_cortex_ai_agents.ipynb`)
Cortex Search, Analyst, Complete, Agents — deployed to M365 Copilot, Teams, Azure AI Foundry, and Copilot Studio. Reference: Westpac ADAPT (mortgage AI), SA Health (74M clinical notes), IndiGo AskPRISM (real-time flight ops).

### Track 3 — Power BI Last-Mile Analytics (`04_powerbi_analytics.ipynb`)
Semantic Views as governed metric layer. DirectQuery, Import, and Direct Lake (Iceberg+OneLake) modes. RLS enforced at Snowflake layer. Reference: ASB Bank, KT Corporation, Coles.

See [DEMO_GUIDE.md](DEMO_GUIDE.md) for full presenter script, talking points, objection handling, and timing guides.

## Business Impact

APJ customer outcomes from the Snowflake + Azure partnership:
- **Westpac ADAPT**: Campaign journeys reduced from 18 hours to seconds; Adobe data refresh from 3 hours to 10 minutes — Snowflake customer story
- **South Australia Health**: 74M clinical notes indexed with Cortex Search — largest Cortex Search index in ANZ — Snowflake customer story
- **IndiGo AskPRISM**: Real-time D+0 flight ops reporting (previously D-1); 14 data sources integrated — Snowflake customer story
- **CelcomDigi**: Full data transformation from Cloudera to Snowflake on Azure — Snowflake customer story
- **KT Corporation**: Chose Snowflake + Power BI over Databricks for cost and performance — Snowflake customer story
- **Domino's Pizza APJ**: GDPR compliance via Snowflake on Azure; DARIA (Snowflake Intelligence) via MS Teams rolling out to global franchisees — Snowflake customer story

## Key Demo Numbers

- **15** tables across 3 industry schemas (Retail, Financial, Aviation)
- **3** Cortex Search services (feedback, loan notes, incident reports)
- **3** Semantic Views with governed metrics (Retail, Banking, Aviation KPIs)
- **4** Microsoft AI integration patterns (Teams, Copilot Studio, AI Foundry, SharePoint)
- **0** bytes moved — Iceberg zero-copy architecture

## License

Apache 2.0 — See [LICENSE](LICENSE) for details.

This is a personal demo project and is not an official Snowflake offering. It comes with no support or warranty. Customer outcomes cited are from publicly available Snowflake customer stories; they represent reported outcomes and are not guarantees of results.
