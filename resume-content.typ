// ============================================================
//  Resume content - imported by resume.typ
//  Edit text here; layout lives in the template.
// ============================================================

// -- Contact --
#let name = "Chris Lansing"
#let location = "Atlanta, GA"
#let email = "cslansin@gmail.com"
#let website = "clansy.net"
#let github = "github.com/cl-ansy"
#let linkedin = "linkedin.com/in/cslansing"

// -- Summary --
#let summary = [
  Software engineer and technical lead with 13+ years building secure, high-performance web products and the platform services behind them. Sets technical direction across teams and takes designs through to production, from platform architecture to LLM agent services. Core strengths in TypeScript, Python, cloud infrastructure, web security, and AI-assisted development. Looking for a Staff or Principal IC role at a product company, owning technical direction and platform strategy.
]

// -- Skills --
#let skills = (
  ("Languages", "JavaScript, TypeScript, Python, SQL"),
  ("Frameworks", "React, Vue, Next.js, Astro, Vite, Flask, FastAPI, Node.js, Puppeteer, Vitest, Jest"),
  ("Data", "PostgreSQL, Redis, DynamoDB, S3"),
  ("Infrastructure", "AWS, GCP, Docker, Kubernetes, Terraform, Grafana, Prometheus, Splunk, Jenkins, Git"),
  ("AI", "LLM agent services, LLM evaluation, Claude Code, MCP, agent-driven development workflows"),
  ("Specializations", "Web Security, Platform Architecture, Performance Engineering, Observability, Browser Automation"),
)

// -- Experience --
#let intuit = (
  company: "Intuit",
  location: "Atlanta, GA",
  title: "Senior Software Engineer (Tech Lead), Mailchimp Brand Platform",
  dates: [Jun 2024 -- Present],
  bullets: (
    [Took an inherited scraping prototype to a shared company platform, with a three-layer architecture (capture, analysis, consumer APIs) that consolidates 4+ teams' duplicate scrapers and serves six product surfaces.],
    [Designed archive replay, capturing each page once as MHTML and replaying it at its true origin, and chose it over raw-HTML replay and WARC by side-by-side measurement. Cut load time up to 88%.],
    [Replaced a third-party browser clustering library that failed load tests with a custom browser manager and job queue (Node.js, Puppeteer, Kubernetes), raising scrape success from 46% to 81% and cutting Chrome memory 63%.],
    [Specified an async scrape architecture where a gateway separates admission from execution, SQS intake keeps slow scrapes from holding up others, and completion goes out as thin events. Lays the groundwork for splitting the service.],
    [Designed the service's capacity and failure model around measured load, moving to fewer, larger pods with a published capacity commitment, one cancellable deadline per request, and deploys that drain in-flight work.],
    [Led scraping security. Retired a legacy scraper with an open SSRF, cutting its cloud cost two-thirds, then moved enforcement to an egress proxy chosen over six alternatives, closing three critical researcher-reported vulnerabilities.],
    [Defined how scraping quality is measured with a five-outcome availability metric and a replay harness that gates every pull request, then led the fixes it surfaced, raising extraction precision 22 points.],
    [Set the split between measured extraction and LLM interpretation and specified the team's first LLM agent service on it, leading it to production in six weeks.],
    [Built an agent-driven development workflow in Claude Code that takes work from ticket through design, implementation, tests, and review, and coached the team on it.],
  ),
)

#let cisco = (
  company: "Cisco",
  location: "Atlanta, GA",
  roles: (
    (
      title: "Software Engineering Leader, Secure Email Threat Defense",
      dates: [Jul 2021 -- Apr 2024],
      bullets: (
        [Dual-hatted as engineering manager and technical lead, owning architecture and development of the user-facing application: data visualization, email threat analysis, and service configuration.],
        [Built the application on Next.js deployed to AWS Fargate, with REST APIs on Lambda in Node and Python runtimes, backed by SQL and NoSQL databases.],
        [Led application security: oversaw penetration tests, coordinated incident response, and drove the product to SOC2 and ISO27001 compliance.],
        [Implemented observability with Datadog: error logging, performance monitoring, and monthly reporting. Tracked user engagement via NPS and Google Analytics.],
      ),
    ),
    (
      title: "Senior Software Engineer, Secure Network Analytics",
      dates: [Apr 2019 -- Jul 2021],
      bullets: (
        [Led API and frontend teams building React-based network data visualizations with Redux and d3.],
        [Created a shared React component library adopted across the organization for design consistency.],
        [Built self-hosted Node.js servers for content delivery and on-premise REST API deployments.],
      ),
    ),
  ),
)

#let onq = (
  company: "onQ",
  location: "Alpharetta, GA",
  title: "Senior Software Engineer",
  dates: [Sep 2017 -- Apr 2019],
  bullets: (
    [Led development of the core video engagement product: HLS/DASH streaming, real-time chat, and SSR with Next.js optimized for third-party embedding.],
    [Contributed to open-source HLS and DASH streaming libraries.],
  ),
)

#let promethean = (
  company: "Promethean",
  location: "Alpharetta, GA",
  title: "Software Engineer",
  dates: [Jan 2014 -- Aug 2017],
  bullets: (
    [Migrated a Kendo UI application to React, improving performance and UX for an educational technology platform.],
    [Built interactive whiteboard features using HTML5 Canvas and geometric algorithms. Used Electron to add native capabilities (screen capture, offline saving, auto-update) to the ClassFlow web app.],
  ),
)

#let morris = (
  company: "Morris Technology",
  location: "Statesboro, GA",
  title: "Solutions Developer",
  dates: [Aug 2012 -- Dec 2013],
  bullets: (
    [Built app widgets and server-side tooling with Python, Django, and JavaScript.],
  ),
)

#let experience = (intuit, cisco, onq, promethean, morris)

// -- Education --
#let education = (
  school: "Georgia Southern University",
  degree: "Bachelor of Science in Computer Science",
  year: "2013",
)

// -- Certifications --
#let certifications = (
  ("GIAC Certified Incident Handler (GCIH)", "2019"),
)

