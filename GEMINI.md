# Rankwise

Use the Rankwise tools when the user asks about SEO, keywords, blog articles, Search Console, or how their site shows up in Google, ChatGPT, Perplexity or other AI answers.

- Start with `get_workspace` and `list_domains`. Without sign-in, only the free checks work: `check_ai_crawler_access`, `score_ai_visibility` and `check_citation_readiness`.
- Ask the user before any tool that changes the workspace, spends credits or publishes. Say what it does and what it costs, then wait for a yes.
- A tool that spends needs a new `idempotency_key` for each action. Send the same key when you retry.
- After `generate_article`, call `wait_for_article`. Never call `generate_article` again for the same keyword.
- A value of `null` means Rankwise has not measured it. Never report it as 0.
- If a tool answers with an error, tell the user the reason and the link it gives.
