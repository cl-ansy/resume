// ============================================================
//  Resume content - imported by resume.typ
//  Edit text here; layout lives in the template.
// ============================================================

// -- Contact --
#let name = "Chris Lansing"
#let location = "Atlanta, GA · Open to remote"
#let email = "cslansin@gmail.com"
#let website = "clansy.net"
#let github = "github.com/cl-ansy"
#let linkedin = "linkedin.com/in/cslansing"

// -- Summary --
#let summary = [
  Software engineer and technical lead with 13+ years building secure, high-performance web products and the platform services behind them. Sets technical direction across teams and takes designs to production, from browser automation to LLM agent services. Looking for a Staff or Principal IC role at a product company.
]

// -- Skills --
#let skills = (
  ("Languages", "JavaScript, TypeScript, Python, SQL, Bash"),
  ("Frameworks", "React, Vue, Next.js, Astro, Vite, Flask, FastAPI, Node.js, Puppeteer, Vitest, Jest"),
  ("Data", "PostgreSQL, Redis, DynamoDB, S3"),
  ("Infrastructure", "AWS, GCP, Linux, Docker, Kubernetes, Terraform, Grafana, Prometheus, Splunk"),
  ("AI", "LLM agent services, LLM evaluation, Langfuse, Claude Code, MCP, agent-driven development workflows"),
  ("Specializations", "Web security, platform architecture, performance engineering, observability, browser automation"),
)

// -- Experience --
#let intuit = (
  company: "Intuit",
  location: "Atlanta, GA",
  title: "Senior Software Engineer (Tech Lead), Mailchimp Brand Platform",
  dates: [Jun 2024 -- Present],
  bullets: (
    [Grew an inherited website-analysis prototype into a shared company platform with a three-layer architecture (capture, analysis, consumer APIs) that consolidates 4+ teams' scrapers and serves six product surfaces.],
    [Replaced a browser clustering library that failed load tests with a custom browser manager and job queue (Node.js, Puppeteer, Kubernetes), raising capture success from 46% to 81% and cutting memory 63%.],
    [Designed archive replay, which captures each page once as MHTML and analyzes the stored copy, chosen over raw-HTML and WARC replay by measurement. Cut load time up to 88%.],
    [Made brand accuracy measurable with a replay harness that scores a human-verified reference set on every build and feeds product KPIs, then led the fixes, raising precision 22 points.],
    [Designed and shipped the team's first LLM agent service in Python in six weeks, with five custom, source-grounded judges that gate every build offline and score production traces online.],
    [Shipped a page-analysis API for an AI onboarding product outside the team, scoped in a day and in production two weeks later, replacing three loads of each customer's site with one.],
    [Led security for the platform. Retired a legacy scraper with an open SSRF, cutting its cloud cost two-thirds, then designed egress enforcement, chosen over six alternatives, that closed three critical researcher-reported vulnerabilities.],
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
        [Led the user-facing application as engineering manager and technical lead, owning its architecture and development across email threat analysis, data visualization, and service configuration.],
        [Built the application on Next.js deployed to AWS Fargate, with REST APIs on Lambda in Node and Python runtimes, backed by SQL and NoSQL databases.],
        [Led application security through penetration tests and incident response, and drove the product to SOC 2 and ISO 27001 compliance.],
        [Set up observability in Datadog for errors and performance with monthly reporting, and tracked user engagement through NPS and Google Analytics.],
      ),
    ),
    (
      title: "Senior Software Engineer, Secure Network Analytics",
      dates: [Apr 2019 -- Jul 2021],
      bullets: (
        [Led API and frontend teams building React-based network data visualizations with Redux and D3.],
        [Created a shared React component library adopted across the organization for design consistency.],
        [Built self-hosted Node.js servers for content delivery and on-premises REST API deployments.],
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
    [Led development of the core video engagement product, with HLS and DASH streaming, real-time chat, and Next.js server rendering built for third-party embedding.],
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

