# B07 Automation and integrations — 2026-11-26
Decision D / HOLD. Actual C11.05 contains 24 functions; grouped mappings are provisional. RepoMind manuals and catalog consulted. Prefer one orchestrator, official APIs, MCP, deterministic browser fallback, explicit approval, SQLite state. No candidate execution or installation.

- API Anything (WT-008): Retain selectively. Official APIs first; session and website drift risks. Discovery / prior research; fresh source audit pending. https://github.com/goodnight000/api-anything
- cstack (WT-009): Reuse selectively. Review skill instructions and rights; no automatic execution. Discovery / prior research; fresh source audit pending. https://github.com/goodnight000/cstack
- Nod (WT-003): Defer. Identity and distinct benefit unresolved. Discovery / prior research; fresh source audit pending. https://github.com/n8n-io/nod
- Hermes Agent (WT-001): Compare. Optional assistant, not automatic execution authority. Discovery / prior research; fresh source audit pending. https://github.com/NousResearch/hermes-agent
- OpenClaw (WT-002): Compare. Overlapping assistant; permission audit. Discovery / prior research; fresh source audit pending. https://github.com/openclaw/openclaw
- Playwright (WT-061): Retain. Deterministic browser baseline. Discovery / prior research; fresh source audit pending. https://github.com/microsoft/playwright
- LangGraph (WT-036): Compare. Stateful orchestration; test restart and approval. Discovery / prior research; fresh source audit pending. https://github.com/langchain-ai/langgraph
- Pydantic AI (WT-037): Priority. Documented durable engine options; https://pydantic.dev/docs/ai/capabilities/durable_execution/overview/. Selected primary documentation reviewed. https://github.com/pydantic/pydantic-ai
- MCP (WT-111): Priority. Consent and tool safety; https://github.com/modelcontextprotocol/modelcontextprotocol/blob/main/docs/specification/2026-07-28/server/tools.mdx. Selected primary documentation reviewed. https://github.com/modelcontextprotocol/modelcontextprotocol
- OpenAPI (WT-112): Priority. Official API definitions before browser fallback. Discovery / prior research; fresh source audit pending. https://github.com/OAI/OpenAPI-Specification
- Agent Skills (WT-113): Compare. Portable skill definition; audit scripts. Discovery / prior research; fresh source audit pending. https://agentskills.io/
- Stagehand (WT-114): Compare. Documented adaptive browser actions; https://www.stagehand.dev/. Selected primary documentation reviewed. https://github.com/browserbase/stagehand
- Browser Use (WT-115): Compare. Exploratory browser agent; limit permissions. Discovery / prior research; fresh source audit pending. https://github.com/browser-use/browser-use
- Temporal (WT-116): Defer. Durability candidate; operational overhead. Discovery / prior research; fresh source audit pending. https://github.com/temporalio/temporal
- DBOS (WT-117): Compare. Python durability candidate. Discovery / prior research; fresh source audit pending. https://github.com/dbos-inc/dbos-transact-py
- Restate (WT-118): Compare. Durable service candidate. Discovery / prior research; fresh source audit pending. https://github.com/restatedev/restate
- Prefect (WT-119): Compare. Processing workflow candidate. Discovery / prior research; fresh source audit pending. https://github.com/PrefectHQ/prefect
- Node-RED (WT-120): Compare. Visual workflow alternative. Discovery / prior research; fresh source audit pending. https://github.com/node-red/node-red
- Activepieces (WT-121): Compare. Community edition candidate; edition license audit. Discovery / prior research; fresh source audit pending. https://github.com/activepieces/activepieces
- n8n (WT-122): Reference. Source available; not unrestricted open source. Discovery / prior research; fresh source audit pending. https://github.com/n8n-io/n8n
- Windmill (WT-123): Compare. Script workflows; edition terms audit. Discovery / prior research; fresh source audit pending. https://github.com/windmill-labs/windmill
- FastMCP (WT-124): Compare. MCP integration SDK candidate. Discovery / prior research; fresh source audit pending. https://github.com/jlowin/fastmcp
- Open Policy Agent (WT-125): Defer. Policy engine if complexity warrants. Discovery / prior research; fresh source audit pending. https://github.com/open-policy-agent/opa
- MCP Registry (WT-126): Priority. Versioned discovery metadata, not execution trust; https://github.com/modelcontextprotocol/registry/blob/main/docs/reference/api/official-registry-api.md. Selected primary documentation reviewed. https://github.com/modelcontextprotocol/registry
- SQLite (WT-031): Reuse. Local workflow state baseline. Discovery / prior research; fresh source audit pending. https://sqlite.org/

## Tests (not run)
- Recipe validation: Reject missing dependencies before execution
- Approval scope: No action outside approved input, destination or cost
- Prompt injection: Untrusted webpage cannot authorize actions
- Recovery: Restart without duplicate side effects
- Cancellation: Stop pending work; disclose irreversible effects
- Tool discovery: Distinguish aliases, versions and untrusted listings
- Browser fallback: Compare deterministic Playwright with Stagehand on public pages
- Creative workflow: Preview a synthetic poster-to-reel recipe; inspect logs and outputs
Full code/license/alias audit and device validation pending. Registry listings not trusted automatically.
