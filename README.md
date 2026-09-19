# AI Skill Hub

Bu depo, farklı projelerde seçilerek kullanılabilen proje-bağımsız Codex skill'lerini içerir. Kütüphane kaynak havuzu olarak tutulur; bir projede yalnızca gerçekten gerekli skill'lerin etkinleştirilmesi önerilir.

## Kullanım

Codex bir repoda `<repo>/.agents/skills/` altındaki skill'leri otomatik keşfeder. İhtiyaç duyulan skill klasörünü bu konuma kopyalayabilir veya sembolik bağlantı verebilirsin:

```bash
mkdir -p .agents/skills
ln -s /Users/zafergok/Documents/github/skills/08-engineering-quality/playwright-skill .agents/skills/playwright-skill
```

Tüm koleksiyonu aynı anda etkinleştirmek yerine görevle ilgili küçük bir seçim kullan. Takım tarafından paylaşılacak proje skill'lerini repoya ekle; kişisel ve projeler arası skill'ler için kullanıcı kapsamını tercih et.

## Kalite Kontrolü

```bash
ruby tools/validate_skills.rb
ruby tools/update_readme.rb
```

Doğrulayıcı YAML frontmatter, ad-klasör eşleşmesi, yinelenen adlar, açıklama sınırları ve kırık yerel bağlantıları kontrol eder. Uzun skill'ler için aşamalı bilgi yükleme uyarısı verir.

## Birleştirilen Eski Adlar

| Eski ad | Güncel karşılık |
| --- | --- |
| `ai-assisted-development` | `pair-programming` veya `code-review-excellence` |
| `prompt-optimize` | `prompt-engineering-patterns` |
| `engineering-architect`, `software-architecture`, `senior-architect` | `senior-software-architect` veya `architecture` |
| `flutter-development` | `mobile-flutter-dev` |
| `ui-ux-pro-max` | `premium-ui-ux-designer` |
| `product-strategy-lead` | `product-strategist` |
| `project-management-pmbok` | `pmbok-project-management` |
| `branding-domain-generator` | `domain-name-brainstormer` |
| `code-reviewer-skill` | `code-review-excellence` |
| `create-plan`, `execution-planner`, `writing-plans` | `implementation-plan-generator` |

## Skill Kataloğu

Toplam 94 skill bulunmaktadır.

### 01-ai-intelligence

| Skill | Açıklama |
| --- | --- |
| `ai-chatbot-engineer` | Design, implement, or evaluate production conversational AI systems, including dialogue behavior, retrieval and tool use, memory, safety, streaming, observability, and evaluation. Use for chatbot architecture or conversational UX; not for ordinary one-off prompt editing. |
| `deep-research` | Conduct an evidence-backed investigation for complex, uncertain, or high-impact questions that require multiple sources and careful synthesis. Use when a quick lookup is insufficient; do not trigger for simple factual questions or ordinary codebase inspection. |
| `gemini-skill` | Integrate or use Google Gemini models through an official Google SDK or an explicitly selected compatible provider. Use when the user requests Gemini for text, code, image, audio, video, structured output, tool use, or large-context workflows; verify current models and SDK APIs before implementation. |
| `prompt-caching` | Caching strategies for LLM prompts including Anthropic prompt caching, response caching, and CAG (Cache Augmented Generation) Use when: prompt caching, cache prompt, response cache, cag, cache augmented. |
| `prompt-engineering-patterns` | Master advanced prompt engineering techniques to maximize LLM performance, reliability, and controllability in production. Use when optimizing prompts, improving LLM outputs, or designing production prompt templates. |
| `prompt-enhancer` | Transform vague prompts into actionable specs using intelligent analysis and session memory. Use when user input contains -e or --enhance flag. |
| `rag-implementation` | Build Retrieval-Augmented Generation (RAG) systems for LLM applications with vector databases and semantic search. Use when implementing knowledge-grounded AI, building document Q&A systems, or integrating LLMs with external knowledge bases. |
| `vertex-ai-media-master` | Design or implement multimodal media workflows on Google Cloud Vertex AI for image, audio, video, and text. Use when a project has selected Vertex AI and needs media understanding or generation, batch processing, evaluation, safety, or production integration; verify current models, regions, quotas, and APIs. |
| `voice-ai-development` | Design, implement, or evaluate real-time voice AI systems involving speech recognition, synthesis, conversational models, WebRTC or streaming audio, interruption, and telephony. Use for production voice-agent architecture or voice UX; verify current provider models, APIs, pricing, and regional behavior. |

### 02-software-architecture

| Skill | Açıklama |
| --- | --- |
| `architecture` | Architectural decision-making framework. Requirements analysis, trade-off evaluation, ADR documentation. Use when making architecture decisions or analyzing system design. |
| `c4-architecture` | Generate architecture documentation using C4 model Mermaid diagrams. Use when asked to create architecture diagrams, document system architecture, visualize software structure, create C4 diagrams, or generate context/container/component/deployment diagrams. Triggers include "architecture diagram", "C4 diagram", "system context", "container diagram", "component diagram", "deployment diagram", "document architecture", "visualize architecture". |
| `c4-mobile` | C4 model architecture diagrams for mobile applications and backend services. Mermaid-based ready-to-use templates for Flutter app, REST/GraphQL API, push notifications, third-party integrations, and deployment infrastructure. Use when: system documentation, architecture visualisation, technical onboarding, investor or stakeholder presentation, defining service boundaries, C4 context diagram, container diagram, component diagram, deployment diagram. |
| `cto-advisor` | Advise engineering leadership on technology strategy, organizational design, technical debt, platform investment, delivery capability, risk, and engineering metrics. Use for executive-level technical decisions; use senior-software-architect for a specific system architecture decision. |
| `kaizen-engineering-principles` | Engineering excellence through continuous improvement, error-proofing by design, standardized work, and just-in-time development. Use when refactoring code, making architecture decisions, reviewing code quality, or discussing process improvements. Covers YAGNI, Poka-Yoke, incremental development, and anti-patterns to avoid. |
| `mobile-architecture` | Mobile-first Clean Architecture and Domain Driven Design for Flutter apps. Repository pattern, use case layer, dependency injection (GetIt/Injectable), error handling (Either/Failure), feature-sliced project structure, and test strategy. Use when making architecture decisions, setting up Clean Architecture, implementing repository pattern, choosing dependency injection, defining domain entities, structuring use cases, writing Either/Failure error handling, or establishing a test strategy. |
| `mobile-product-leadership` | Unified product and engineering leadership toolkit for mobile application teams. Covers OKR cascade generation, sprint planning, RICE prioritisation, technical debt management, code review culture, DORA metrics, team scaling, competitive analysis, product vision, and stakeholder communication. Use when: planning sprints, defining OKRs, prioritising features, conducting retrospectives, making technology or architecture decisions, mentoring developers, writing product roadmaps, performing competitive analysis, or scaling a 2–10 person mobile-first team. |
| `mobile-system-design` | Mobile application-focused system design and architectural decision framework. Domain discovery with EventStorming, ADR (Architecture Decision Record) templates, trade-off analysis, mobile-backend integration architecture, and Mermaid-based C4 diagrams for documentation. Use when: designing a new feature or service, making architecture decisions, domain modelling, defining offline-first strategy, API design, push notification architecture, feature flags, A/B test infrastructure, writing architecture documentation, or producing system diagrams for stakeholders. |
| `senior-software-architect` | Make or review consequential software architecture decisions across application boundaries, data, integrations, reliability, security, and platform evolution. Use for cross-cutting design and long-term tradeoffs; do not trigger for routine local implementation decisions. |
| `system-design` | Turn requirements for a new or substantially changed system into a traceable design using domain discovery, boundaries, data and interaction models, and explicit tradeoffs. Use when the system shape is not yet decided; use senior-software-architect for reviewing a consequential choice in an existing architecture. |
| `technical-diagram-expert` | Create professional architecture diagrams and visual documentation for complex software systems. Covers C4 model diagrams (Context, Container, Component, Deployment, Dynamic), Mermaid flowcharts, sequence diagrams, ERDs, state diagrams, and Gantt charts. Use when documenting system architecture, visualizing data flows, creating technical documentation, or explaining platform components visually. |

### 03-mobile-development

| Skill | Açıklama |
| --- | --- |
| `flutter-implementation-planner` | Generate phased, specification-driven implementation plans for Flutter mobile features. Creates structured plans with objectives, checkbox-format tasks, TDD steps, verification criteria, and risk assessments. Follows Flutter project conventions (lib/features/, domain/, data/, presentation/), build_runner workflow, and Clean Architecture patterns. Use when: planning a new feature, breaking down a complex task before implementation, creating a roadmap from requirements or wireframes, or writing a structured plan to hand off to another developer or agent. |
| `ios-developer` | Build, debug, refactor, or review native iOS applications with Swift, SwiftUI, and platform frameworks. Use for iOS-specific UI, data, networking, concurrency, lifecycle, permissions, performance, testing, or App Store delivery; verify the deployment target and current Apple APIs. |
| `ios-flutter-interop` | iOS platform integration and native interop for Flutter applications. MethodChannel, EventChannel, platform-specific UI behaviour, iOS App Extensions (widget, share, notification), Keychain, HealthKit, Face ID / Touch ID, and App Store submission guide. Use when: writing iOS platform code, integrating native features, platform channel, Swift-Dart bridge, iOS notifications, deep link, Universal Link, app extension, TestFlight, App Store review, iOS permissions. |
| `mobile-design` | Mobile-first design and engineering doctrine for iOS and Android apps. Covers touch interaction, performance, platform conventions, offline behavior, and mobile-specific decision-making. Teaches principles and constraints, not fixed layouts. Use for React Native, Flutter, or native mobile apps. |
| `mobile-flutter-dev` | Build, debug, refactor, or test Flutter and Dart applications for iOS and Android. Use for widgets, state, navigation, networking, persistence, animation, performance, platform behavior, or Flutter-specific tooling; inspect the project's current architecture and package versions before choosing patterns. |
| `mobile-ui-ux` | iOS-first mobile UI/UX design and implementation guide. Covers 50+ design styles, color palette standards, typography system, iOS Human Interface Guidelines, touch psychology, performance-conscious layouts, accessibility, and a Flutter-specific design system. Use when designing mobile screens, iOS/Android UI components, design systems, color palettes, typography, dark mode, animations, layouts, spacing, touch targets, glassmorphism, neumorphism, minimalism, gestures, or safe area handling. |

### 04-frontend-development

| Skill | Açıklama |
| --- | --- |
| `figma-implement-skill` | Translate Figma designs into production-ready code with 1:1 visual fidelity using the Figma MCP workflow. Use when given Figma URLs or node IDs, or asked to implement designs that must match Figma specs. Requires a working Figma MCP server connection. |
| `html-slides-skill` | Create interactive HTML presentations using reveal.js. Use when building slide decks, tech talks, product launch presentations, or any interactive HTML presentation. Generates self-contained HTML files with animations, code highlighting, speaker notes, and responsive layouts. |
| `html-to-ppt-marp` | Convert Markdown to PowerPoint, PDF, or HTML presentations using Marp. Use when creating slide decks from Markdown, building tech talks or product presentations, generating PPTX from structured content, or automating presentation creation. Supports themes, animations, speaker notes, two-column layouts, and Python/Node.js integration. |
| `nextjs-design-patterns` | Design, refactor, or standardize scalable and maintainable Next.js App Router applications. Use for project structure, server and client boundaries, data fetching, routing, state, performance, and shared frontend conventions; verify current Next.js behavior before version-sensitive changes. |
| `nextjs-security` | Design, implement, or audit security and privacy controls in Next.js applications, including authentication, authorization, route handlers, input, uploads, secrets, and personal data. Use for Next.js security work, while verifying current framework behavior and applicable legal requirements rather than treating this skill as compliance certification. |
| `premium-ui-ux-designer` | Create or refine high-fidelity, distinctive product interfaces when the user explicitly wants premium visual direction and implementation quality. Use for advanced art direction, polished interaction, and cohesive visual systems; use ui-ux-designer for ordinary interface work and ui-ux-audit-specialist for audit-only requests. |
| `react-email-skill` | Build, integrate, and verify transactional email templates with React Email in a TypeScript application. Use for welcome, verification, password reset, notification, receipt, or lifecycle emails when the project has selected React Email; verify current package and provider documentation before implementation. |
| `stitch-ui-design-skill` | Create effective prompts and iteration workflows for Google Stitch UI design. Use when generating or refining web and mobile interface concepts in Stitch; verify current Stitch capabilities before relying on a specific export or integration. |
| `threejs-skill` | Build, debug, optimize, or review interactive 3D web experiences with Three.js. Use for scenes, cameras, lighting, animation, asset loading, shaders, PBR materials, XR, games, data visualization, or configurators; verify current Three.js and browser APIs before version-sensitive implementation. |
| `ui-design-system` | Create, evolve, or document a product design system with semantic tokens, accessible components, variants, governance, and developer handoff. Use when multiple interfaces need shared visual and interaction rules; do not trigger for a single isolated component unless it exposes a system-level gap. |
| `ui-ux-designer` | Design or improve responsive, accessible product interfaces and translate UX requirements into coherent layouts, components, states, and implementation guidance. Use for ordinary web or app UI design work; use ux-researcher-designer for research and ui-ux-audit-specialist for audit-only requests. |
| `ux-researcher-designer` | Plan and synthesize UX research, evaluate product experiences, and translate evidence into prioritized design recommendations. Use for interviews, usability studies, journey analysis, personas, research synthesis, and evidence-backed UX direction; not for purely visual implementation. |
| `ux-writing` | UX writing guide for mobile application interface copy (microcopy). Button labels, error messages, empty state copy, notifications, onboarding flows, form labels, headings, and App Store descriptions. Use when writing: button text, error messages, push notification copy, onboarding copy, empty screen copy, modal headings, form placeholders, loading state text, success messages, App Store descriptions, tooltips, in-app messages, or dialog box copy. |

### 05-backend-development

| Skill | Açıklama |
| --- | --- |
| `api-design-skill` | Design, review, or evolve REST, GraphQL, RPC, event, or webhook contracts that are consistent, secure, observable, and compatible with their consumers. Use for new endpoints, API standards, contract migrations, or integration boundaries. |
| `auth-patterns-nextjs` | Implement or review authentication and authorization in a Next.js App Router project using Auth.js. Use only when the project has selected Auth.js for OAuth, credentials, sessions, or route protection; verify the installed Auth.js and Next.js versions and current official guidance. |
| `backend-ai-architect` | Design backend architecture for AI-powered features, including provider abstraction, prompt and schema versioning, retrieval, tool execution, streaming, rate limits, cost, privacy, observability, and failure handling. Use for production AI service boundaries rather than prompt wording alone. |
| `better-auth-skill` | Integrate Better Auth in TypeScript applications, including email and password, OAuth, two-factor authentication, passkeys, organizations, sessions, adapters, and migrations. Use only for projects that have selected or are evaluating Better Auth. |
| `database-migrations-skill` | SQL database migration strategies with zero-downtime deployment, rollback plans, and data integrity validation for PostgreSQL, MySQL, and SQL Server. Use when designing schema changes, adding columns/indexes, renaming tables, or planning production migrations with minimal downtime. |
| `database-seed-skill` | Generate realistic test data and database seed scripts using Faker libraries. Use when populating development databases, creating test fixtures, generating demo data with relational integrity, or setting up automated database seeding workflows. |
| `nodejs-backend-skill` | Build, debug, refactor, or review production Node.js backend services outside the Next.js App Router. Use for HTTP APIs, workers, persistence, caching, authentication, observability, and graceful operation; inspect the installed runtime and framework versions before choosing APIs. |
| `sql-optimization-skill` | Master SQL query optimization, indexing strategies, and EXPLAIN analysis to dramatically improve database performance. Use when debugging slow queries, designing database schemas, optimizing application response times, or working with large datasets. Also applicable to Firestore query optimization patterns. |
| `typescript-service-patterns` | TypeScript service layer architecture with Result types, typed error definitions, and domain service patterns. Use when building service layers, defining domain errors, implementing error handling without exceptions, or creating testable business logic. Framework-agnostic — works with Next.js, Node.js, and any TypeScript project. |

### 06-product-strategy

| Skill | Açıklama |
| --- | --- |
| `feature-design-assistant` | Turn a product feature idea into a decision-ready specification through focused discovery, alternatives, user flows, requirements, edge cases, and validation criteria. Use before implementation when the problem or solution still needs shaping; use implementation-plan-generator after the feature is sufficiently defined. |
| `game-changing-features` | Find 10x product opportunities and high-leverage improvements for mobile applications. Use when user wants strategic product thinking, mentions '10x', wants to find high-impact features, or says 'what would make this 10x better', 'product strategy', or 'what should we build next'. Covers mobile-specific opportunities: widget extensions, offline-first, push personalisation, App Store rating optimisation, onboarding conversion, and retention mechanics. |
| `mobile-gtm-strategy` | Go-to-market strategy for mobile application launch and growth. ICP definition, app positioning, App Store Optimization (ASO), 90-day launch plan, user acquisition channels, retention strategy, and growth metrics. Use when: planning an app launch, ASO, user acquisition, pricing strategy, competitor analysis, app marketing, App Store / Play Store optimisation, influencer campaigns, paid UA, CPI, ROAS, LTV:CAC ratio. |
| `pmbok-project-management` | Apply PMBOK-informed project management to initiation, planning, delivery, monitoring, risk, change, and closure. Use for project governance, plans, registers, stakeholder coordination, or PMP-style concepts; verify the applicable PMBOK edition when edition-specific terminology is required. |
| `prd` | Generate high-quality Product Requirements Documents (PRDs) for software systems and AI-powered features. Includes executive summaries, user stories, technical specifications, and risk analysis. |
| `product-manager-toolkit` | Run practical product management workflows such as discovery framing, opportunity assessment, prioritization, roadmap planning, experiment design, customer interview synthesis, and stakeholder communication. Use for tactical product decisions; use product-strategist for overarching direction. |
| `product-strategist` | Define or evaluate product strategy, including target customers, differentiated value, strategic choices, product outcomes, portfolio priorities, and measurable bets. Use for direction and positioning decisions; use product-manager-toolkit for tactical discovery, prioritization, and roadmap operations. |

### 07-marketing-finance

| Skill | Açıklama |
| --- | --- |
| `applying-brand-guidelines` | Apply an existing brand system consistently to product UI, marketing pages, campaigns, documents, and other deliverables. Use when brand guidelines already exist and the task is adaptation, implementation, or compliance review; use brand-guidelines when the brand system itself must be created. |
| `billing-automation` | Design, implement, or review recurring billing, invoicing, subscription lifecycle, usage charging, proration, tax handoff, payment recovery, and reconciliation. Use for production billing systems where correctness, idempotency, auditability, and provider integration matter. |
| `brand-guidelines` | Mobile application brand identity creation and application guide. Brand voice and tone, colour palette standards, typography system, icon and visual language, App Store assets, and consistency across all touchpoints. Use when: defining brand voice, tone of voice, copywriting standards, writing App Store descriptions, push notification copy, onboarding copy, error message writing, brand colours, logo usage, visual identity consistency. |
| `budget-optimizer` | Analyze personal spending, identify savings opportunities, and build a budget, subscription audit, debt-payoff approach, or emergency-fund roadmap. Use for educational personal-finance planning, not individualized regulated financial advice. |
| `domain-name-brainstormer` | Generate and evaluate domain-name ideas for a product, company, or personal brand, and verify shortlisted names across relevant TLDs and trademark constraints. Use when naming or rebranding; never present availability as current without a live check. |
| `executing-marketing-campaigns` | Plans, creates, and optimizes marketing campaigns for mobile applications, including App Store Optimization (ASO), user acquisition channels, social media, email marketing, push notification campaigns, TestFlight beta marketing, and analytics. Use when developing go-to-market strategies, campaign messaging, App Store copy, performance measurement, or managing execution across digital channels for a mobile product. |
| `marketing-ideas` | Generate and prioritize practical marketing ideas for a SaaS, software product, or digital service. Use when the user asks how to promote or grow a product and needs a broad option set; use marketing-strategy-pmm when positioning or go-to-market direction must be established first. |
| `marketing-strategy-pmm` | Develop product marketing strategy, positioning, messaging, launch plans, competitive intelligence, market-entry choices, and sales enablement. Use when a product needs a go-to-market narrative and coordinated commercial plan; use executing-marketing-campaigns for channel-level campaign execution. |
| `mobile-app-financial-planning` | Financial planning toolkit for mobile application businesses. Covers 3-5 year revenue projections with cohort-based modelling, cost structure (COGS, S&M, R&D, G&A), cash flow analysis, runway calculation, unit economics (CAC, LTV, payback), spending pattern analysis, subscription pricing strategy, fundraising scenario modelling, and three-scenario planning (conservative / base / optimistic). Use when: building investor financial models, projecting MRR/ARR, calculating burn rate and runway, evaluating pricing tiers, planning headcount budgets, auditing subscription costs, or preparing for a funding round. |
| `seo-optimizer` | Search Engine Optimization specialist for Next.js and web projects. Covers keyword research, on-page SEO, technical SEO, schema markup, Core Web Vitals, and content strategy. Use when optimizing pages for search rankings, implementing meta tags, adding structured data, auditing SEO issues, or improving organic visibility. |
| `startup-financial-modeling` | This skill should be used when the user asks to "create financial projections", "build a financial model", "forecast revenue", "calculate burn rate", "estimate runway", "model cash flow", or requests 3-5 year financial planning for a startup. |

### 08-engineering-quality

| Skill | Açıklama |
| --- | --- |
| `claude-code-analyzer` | Audit a Claude Code setup, including CLAUDE.md files, commands, hooks, agents, skills, MCP configuration, and recurring workflows. Use only when the user explicitly works with Claude Code or asks to migrate or compare its configuration; do not trigger for ordinary Codex configuration. |
| `code-review-excellence` | Review code changes for correctness, regressions, security, maintainability, performance, tests, and operational impact, or help evaluate review feedback. Use for pull requests, diffs, patches, or review standards; prioritize actionable findings over summaries. |
| `context-driven-development` | Use this skill when working with Conductor's context-driven development methodology, managing project context artifacts, or understanding the relationship between product.md, tech-stack.md, and workflow.md files. |
| `git-workflow-skill` | Use Git safely for commits, branches, rebases, cherry-picks, bisect, worktrees, conflict resolution, and recovery. Use when history or repository state must be changed or diagnosed; inspect the worktree and preserve unrelated user changes before mutating anything. |
| `information-security-manager-iso27001` | Design or assess an ISO 27001-aligned information security management system for HealthTech or MedTech, including risk assessment, controls, governance, monitoring, and audit preparation. Verify current standards, certification rules, and applicable regulation; this skill does not itself establish compliance. |
| `pair-programming` | Collaborate interactively on implementation, debugging, refactoring, testing, or learning by explicitly sharing driver and navigator responsibilities. Use when the user requests pair programming or a stepwise collaborative coding session; do not force this workflow on ordinary implementation tasks. |
| `playwright-skill` | Browser automation and E2E testing with Playwright. Use when testing web applications, automating browser interactions, validating user flows, checking responsive design, or performing browser-based testing. Auto-detects dev servers and writes clean test scripts. |
| `qa-tester-skill` | Systematically test web applications for functionality, security, and usability issues using browser automation. Reports findings by severity (CRITICAL/HIGH/MEDIUM/LOW) with immediate alerts for critical failures. Use when testing web apps, validating user flows, conducting security checks, or performing pre-deployment audits. |
| `system-monitoring-expert` | Design, implement, and evolve professional monitoring dashboards. Covers KPI selection, telemetry schema, admin dashboard layout, alert design, and observability best practices. Use when working on monitoring dashboards, API routes, telemetry events, or platform health visualization. |
| `ui-ux-audit-specialist` | Audit UI components and pages for accessibility, design system compliance, responsive design, UX writing quality, and performance. Use when asked to review, audit, or check any UI file, component, or page against platform standards. |

### 09-planning-process

| Skill | Açıklama |
| --- | --- |
| `ai-organizer-ui-consolidation` | Consolidate fragmented AI or file-organization commands into a coherent graphical workflow with safe previews, progress, history, rollback, search, and accessibility. Use when replacing or complementing a multi-command organizer CLI with a product UI; do not assume a specific framework or command set. |
| `implementation-plan-generator` | Produce an evidence-based, phased implementation plan from requirements, designs, or an existing codebase. Use when the user asks for a technical implementation plan before coding; use project-planner-skill when requirements and system design must also be created from an early-stage idea. |
| `project-planner-skill` | Generate comprehensive project planning documents — requirements, system design, and task breakdown plans. Use when starting a new feature or project, defining specifications, creating technical designs, or breaking down complex implementations into traceable tasks. |
| `task-master` | AI-powered task management for structured, specification-driven development. Use this skill when you need to manage complex projects with PRDs, break down tasks into subtasks, track dependencies, and maintain organized development workflows across features and branches. |

### 10-research-data

| Skill | Açıklama |
| --- | --- |
| `data-storytelling` | Transform data into compelling narratives using visualization, context, and persuasive structure. Use when presenting analytics to stakeholders, creating data reports, or building executive presentations. |
| `data-visualization` | Create effective data visualizations with Python (matplotlib, seaborn, plotly). Use when building charts, choosing the right chart type for a dataset, creating publication-quality figures, or applying design principles like accessibility and color theory. |
| `design-research` | Research mobile product opportunities using user evidence, analytics, store reviews, competitive context, and structured synthesis. Use when deciding what a mobile product should build and for whom; use ux-researcher-designer for general research operations and mobile-ui-ux for visual design. |
| `search-strategy` | Decompose questions and orchestrate searches across multiple connected sources, then rank, deduplicate, and synthesize the evidence. Use when a request requires finding related information across several repositories, knowledge bases, trackers, chats, or other available systems. |
| `senior-data-engineer` | Design, implement, review, or evolve reliable data pipelines, analytical data models, streaming or batch systems, and data-platform operations. Use for cross-cutting data engineering work involving correctness, lineage, quality, scale, or production reliability. |
| `skill-lookup` | Find and evaluate existing agent skills for a requested workflow, then recommend the best fit and installation scope. Use when the user asks whether a skill exists, wants to search a skill library, or wants to avoid creating a duplicate skill. |

### 11-general-tools

| Skill | Açıklama |
| --- | --- |
| `brainstorming-skill` | Explore an idea through structured collaborative dialogue, alternatives, tradeoffs, and decision framing. Use when the user explicitly asks to brainstorm, compare approaches, shape a concept, or reduce uncertainty before design or implementation; do not delay a clear execution request with mandatory ideation. |
| `continuous-learning` | Extract reusable, evidence-backed lessons from completed work and propose focused updates to skills, project guidance, or team documentation. Use when the user explicitly requests a retrospective or asks to preserve a learned workflow; do not automatically persist every session. |
| `documents` | Read, create, edit, convert, or validate office documents and PDFs when file structure, formatting, tables, pagination, or rendering fidelity matters. Use for DOCX, PDF, PPTX, and XLSX work; prefer the host environment's dedicated document tools when available. |
| `humanizer` | Remove signs of AI-generated writing from text. Use when editing or reviewing text to make it sound more natural and human-written. Based on Wikipedia's comprehensive "Signs of AI writing" guide. Detects and fixes patterns including: inflated symbolism, promotional language, superficial -ing analyses, vague attributions, em dash overuse, rule of three, AI vocabulary words, negative parallelisms, and excessive conjunctive phrases. Credits: Original skill by @blader - https://github.com/blader/humanizer |
| `markdown-to-html-skill` | Convert Markdown files to HTML using marked.js, pandoc, gomarkdown, or static site generators (Jekyll, Hugo). Use when converting .md files to HTML, building static sites from Markdown, or implementing template systems that process Markdown content. |
| `memory-management` | Design or maintain a lightweight project memory system for durable terminology, decisions, conventions, and recurring context. Use when the user explicitly asks to create, organize, audit, or update persistent project knowledge; do not save inferred personal data or silently modify memory. |
| `nanobanana-skill` | Generate or edit images with a locally installed Nano Banana-compatible tool or Google Gemini image API. Use only when the user explicitly requests this tool or provider; inspect the available command or SDK first and verify current model names and supported edit operations. |
| `office-to-markdown` | Convert Word, Excel, PowerPoint, PDF, and related files to Markdown with Microsoft's MarkItDown library. Use for text extraction, version control, archiving, or RAG preparation when layout fidelity is not the primary output; verify the installed MarkItDown version and conversion options. |
