# kafka-streaming-app

Lightweight Kafka streaming examples and local integration scripts used for testing producers, connectors and local development.

Overview
- Producers that generate example events are under `producers/`.
- Local setup scripts and helper tooling are under `scripts/` and `postgres/`.
- `docker-compose.yml` and connector Dockerfiles provide an easy local Kafka + Connect environment.

Prerequisites
- Python 3.8+ (for producer scripts and tests)
- Docker & Docker Compose (optional, for a local Kafka stack)

Quickstart (local, development)

1. Create and activate a Python virtualenv (recommended):

```bash
python -m venv .venv
source .venv/bin/activate
```

2. Install dependencies:

```bash
python -m pip install -r requirements.txt
python -m pip install -r requirements-dev.txt
```

3. Run a producer example (from the repository root):

```bash
python producers/order-producer/order_generator.py
```

4. Run unit tests:

```bash
python -m pytest -q
```

Using Docker Compose (optional)

```bash
docker-compose up -d
# use the included scripts/ to create topics and configure connectors as needed
```

Repository layout (high level)
- `producers/` — producer examples and per-producer tests
- `scripts/` — helper shell scripts for Kafka and Postgres setup
- `postgres/` — local Postgres init SQL
- `Dockerfile.connect`, `docker-compose.yml` — local Kafka/Connect stack

Contributing
- Run tests and linters before opening a PR.
- Add or update documentation in the relevant subfolder (e.g. `producers/<name>/README.md`).

Questions or requests? Open an issue or ask me to add a CI workflow to run tests automatically.
