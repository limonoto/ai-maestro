# ai-maestro

An open-source agent builder and runtime platform for skill-powered AI agents. Build, compose, and orchestrate reusable agent skills without workflow graphs or CLI complexity — describe what you want, and ai-maestro finds existing skills, drafts missing ones, and wires everything together.

## Why ai-maestro?

Modern AI agents are powerful, but they lack the structured knowledge needed to perform real-world tasks reliably. ai-maestro solves this by treating **skills as first-class artifacts** — versioned, composable, and reviewable packages of domain expertise that agents load on demand.

Instead of hand-wiring brittle workflow graphs, you describe your agent in natural language. ai-maestro handles the rest: discovering relevant skills, generating missing ones, connecting tools and MCP servers, and publishing the result as a ready-to-use endpoint.

## Key Features

- **Skills as First-Class Artifacts** — Versioned, reviewable skill packages (contracts, references, rubrics, helpers) instead of brittle workflow graphs.
- **"Compose My Agent" Workflow** — Describe what you want in plain language; ai-maestro finds and reuses existing skills, drafts missing ones, and composes a complete agent.
- **Tool + MCP Wiring** — Connect tools and MCP servers to your agents without writing glue code.
- **Instant Publishing** — One-click deployment as a Web Chat (shareable link) or API endpoint (integration-ready).
- **Container-First Isolation** — Run agents in Docker containers or Kubernetes pods for clean, reproducible execution.
- **Custom Executors** — Assign custom Docker images or K8s runtimes per agent for GPU/ML/HPC workloads.
- **Skill Lifecycle Management** — GitHub import, one-click updates, multi-format import/export, version history, diff/rollback, and local sync.
- **Skill Evolution from Reality** — Improve skills automatically using feedback and execution traces, with proposed rewrites you can review before accepting.
- **Skill Library Organization** — Categories, pinning, and lightweight discovery to keep things manageable at scale.

## Getting Started

### Prerequisites

- Docker and Docker Compose
- At least one LLM API key (see supported providers below)

### Installation

```bash
git clone 
cd ai-maestro/docker

# Copy the environment template and add your API key(s)
cp .env.example .env

# Launch all services
docker compose up -d
```

Open `http://localhost:62600` and click **"Compose Your Agent"** to get started.

### Supported LLM Providers

ai-maestro supports multiple LLM backends. Add the corresponding API key to your `.env` file:

| Provider        | Environment Variable |
| --------------- | -------------------- |
| OpenAI          | `OPENAI_API_KEY`     |
| Anthropic       | `ANTHROPIC_API_KEY`  |
| Google Gemini   | `GOOGLE_API_KEY`     |
| Moonshot (Kimi) | `MOONSHOT_API_KEY`   |

> **Note:** You can also configure API keys through the Web UI under **Environment** settings after launch.

### Development Setup

```bash
cd ai-maestro/docker
cp .env.example .env

# Build and run from source
docker compose -f docker-compose.dev.yaml up -d

# After code changes, redeploy specific services:
./redeploy.sh          # all services
./redeploy.sh api      # API only
./redeploy.sh web      # Web only
```

### Stopping and Cleanup

```bash
cd ai-maestro/docker

# Stop services
docker compose down

# Stop and remove all data
docker compose down -v
```

## Usage

### 1. Compose an Agent

Navigate to the web interface, click **"Compose Your Agent"**, and describe what you need. For example:

> "Build an agent that takes a research paper PDF, extracts key findings, and generates a summary slide deck."

ai-maestro will identify the skills needed, draft any that are missing, and assemble the agent.

### 2. Manage Skills

Import skills from GitHub repositories, create new skills from scratch, or let ai-maestro evolve existing skills based on execution feedback. Every change is versioned with full diff and rollback support.

### 3. Publish and Integrate

Deploy your agent instantly as:

- **Web Chat** — a shareable link anyone can use
- **API Endpoint** — integrate into your existing applications and workflows

## Architecture Overview

```
┌─────────────────────────────────────┐
│            Web UI / API             │
├─────────────────────────────────────┤
│         Agent Composer              │
│  (skill discovery + composition)    │
├──────────┬──────────┬───────────────┤
│  Skill   │   Tool   │    MCP        │
│  Library │  Registry│   Servers     │
├──────────┴──────────┴───────────────┤
│     Executor Layer (Docker/K8s)     │
└─────────────────────────────────────┘
```

## Contributing

We actively welcome contributions from the community! Whether it's a bug report, a feature request, or a code contribution — every bit of input helps make ai-maestro better.

### How to Contribute

1. **Report Issues** — Found a bug or have a feature idea? [Open an issue](https://github.com/YOUR_USERNAME/ai-maestro/issues) and describe what you encountered or what you'd like to see. Please include steps to reproduce for bugs.
2. **Submit Pull Requests** — Fork the repo, create a feature branch, and submit a PR. We review all contributions and provide feedback.
3. **Share Feedback** — Even if you're not contributing code, we'd love to hear how you're using ai-maestro, what's working, and what could be improved. Open a discussion or an issue to share your thoughts.
4. **Improve Documentation** — See something unclear or missing in the docs? PRs for documentation improvements are always welcome.

### Development Guidelines

- Write clear commit messages describing the change
- Include tests for new features when applicable
- Follow existing code style and conventions
- Keep PRs focused — one feature or fix per PR

> **We're looking for feedback!** If you have ideas on how to improve ai-maestro, suggestions for new skill types, or thoughts on the developer experience — please don't hesitate to [open an issue](https://github.com/YOUR_USERNAME/ai-maestro/issues). Your input directly shapes the roadmap.

## Roadmap

- [ ] Skill marketplace for community-shared skills
- [ ] Multi-agent orchestration and inter-agent communication
- [ ] Visual skill editor with drag-and-drop composition
- [ ] Built-in evaluation and benchmarking for agent outputs
- [ ] Plugin system for custom executor backends

## License

This project is licensed under the Apache License 2.0. See the [LICENSE](LICENSE) file for details.

## Attribution

This project is derived from the open-source release of skill-compose, originally licensed under Apache License 2.0.
