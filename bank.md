# Bullet bank

Spare bullets that clear the bar but are not in `resume-content.typ`. Swap one in when a posting calls for it. The evidence behind each lives in the author's private work notes.

## Intuit

- Specified an async scrape architecture where a gateway separates admission from execution, SQS intake keeps slow scrapes from holding up others, and completion goes out as thin events. Lays the groundwork for splitting the service.
- Designed the service's capacity and failure model around measured load, moving to fewer, larger pods with a published capacity commitment, one cancellable deadline per request, and deploys that drain in-flight work.
- Grew the scraping service into a cross-team platform dependency for customer identification (30-50 TPS), data science AI inference, and AI brand voice extraction.
- Drew the ownership boundary for the v2 scraping API, where the scraper suggests, the downstream service owns the record, and content-derived asset ids stay stable across re-scrapes.
- Sized batch scraping from measured throughput (a 1M-URL batch drains in about 46 hours) and used it to justify producer-side admission control.
- Proposed how teams outside the platform add custom extraction, with independently owned extractors behind explicit contracts, ruling out consumer-submitted scripts as a code-execution risk.
- Designed a two-phase render wait shared by both scrape endpoints, separating fatal navigation timeouts from tolerable settle timeouts so every result reports how fully the page loaded.
- Ran a model A/B test on the LLM agent service that cut latency 32%, and moved model choice into config so the next swap needs no code change.
- Set the split between measured extraction and LLM interpretation and designed the team's first LLM agent service on it, shipping it to production in six weeks.
- Diagnosed the remaining accuracy misses as one ranking gap and led the fix, raising primary color precision 64 points.
- Moved the LLM agent service to agent-scoped identity tokens instead of forwarding user credentials, so downstream services can enforce least privilege on agent traffic.
- Designed a multi-page site archive format that stays plain MHTML. On an 8-page crawl, one archive was 37% smaller than separate files.
- Moved the service to native ESM with no build step and a versioned prebuilt browser image, making builds reproducible on every developer machine and in CI.
- Built the team's first Grafana/Mimir observability stack.
- Drove a legacy-to-modern email editor migration, building the experiment infrastructure, entry-point routing, and user safety guardrails.
- Led the migration from Pusher to an internal pub/sub eventing platform, removing a vendor dependency for real-time event delivery.
- Built the team's first local development environment, with Docker Compose across four services, live code sync, LocalStack, and device auth in one command.
- Mentored a new engineer to independent delivery within six weeks.
- Documented the brand platform's service ownership, call graph and failure modes as versioned AI-tooling plugins, so engineers across the org can load it into any agent session.
