# SPAN: Spatial Narratives Research Application

SPAN is a Flask web application for exploring spatial, temporal, and narrative patterns in historical corpora. The current application supports two main research areas:

- **Holocaust / Shoah testimony data**: PostgreSQL-backed search, survivor/interview exploration, transcript-derived visualizations, movement views, graphs, and timeline/map interfaces.
- **Lake District historical writing**: paragraph search, source filtering, place maps, sentiment and spatial-language dashboards, comparison views, and text-level journey/timeline visualization.

The application is intended for research use by scholars and project collaborators. It combines search, visual analytics, and close reading so that users can move from a conceptual question to the underlying textual evidence.

## Current Capabilities

- Cross-corpus home page and research navigation.
- User guide and visualization catalog.
- Holocaust corpus search across testimony-derived documents, including profiles, Q/A pairs, transcript segments, and metadata facts.
- Shoah YouTube interview explorer for the public 76-interview dataset.
- Testimonial graph, survivor journey, collective movement, and temporal/spatial views.
- Lake District search dashboard with source-aware search scope.
- Lake District text, genre, author, and period filters.
- Lake District place map, sentiment scatterplot, ranked evidence, comparison view, and text-level journey timeline.
- Export support for selected Lake District text/map evidence.

## Runtime Architecture

SPAN is made of two runtime parts:

1. **Flask application container**
   - Entrypoint: `run.py`
   - Main route module: `apps/main/main_routes.py`
   - Templates: `apps/templates/`
   - Static assets and prepared JSON/CSV/XLSX data: `apps/static/`

2. **PostgreSQL database service**
   - Runs separately from the Flask app in production.
   - Provides search and visualization data for the Holocaust and Lake District corpora.
   - The Flask app connects through environment variables.

SQLite files and large generated database dumps are local/runtime artifacts and are intentionally excluded from Git.

## Important Routes

- `/index` - SPAN research workspace home page.
- `/user_guide` - user guide and research workflow explanation.
- `/visualizations` - visualization catalog.
- `/ht_index` and `/ht_search` - Holocaust corpus search.
- `/shoah_youtube` - Shoah YouTube interview explorer.
- `/ht_graph` - testimonial graph.
- `/journey` - survivor journey map/timeline.
- `/movements` - collective movement Sankey view.
- `/spatial_experiences` - temporal/spatial analysis view.
- `/ld_index` and `/ld_search` - Lake District search dashboard.
- `/ld_compare` - Lake District comparison view.
- `/ld_text_journey` - Lake District text-level journey/timeline.
- `/research_chat` - evidence-oriented retrieval interface.

## Environment Variables

Create a `.env` file from `env.sample` and set deployment-specific values. Do not commit `.env`.

Core Flask settings:

```bash
DEBUG=False
FLASK_APP=run.py
SECRET_KEY=<strong-secret-key>
ASSETS_ROOT=/static/assets
```

PostgreSQL settings:

```bash
POSTGRES_HOST=<postgres-host-or-service-name>
POSTGRES_PORT=5432
POSTGRES_USER=<postgres-user>
POSTGRES_PASSWORD=<postgres-password>

LD_DB_NAME=lakedistrict
HT_DB_NAME=holocaust
```

Search and embedding settings:

```bash
SEARCH_MODE=lexical
OPENAI_API_KEY=
OPENAI_EMBEDDING_MODEL=text-embedding-3-small
EMBEDDING_PROVIDER=ollama
OLLAMA_BASE_URL=http://localhost:11434
OLLAMA_EMBEDDING_MODEL=nomic-embed-text
```

Use `SEARCH_MODE=lexical` for the simplest production deployment. Hybrid/vector search requires the PostgreSQL schema and embedding columns prepared by the Holocaust search ETL.

## Local Development

Create a virtual environment and install dependencies:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
```

Run the Flask app:

```bash
FLASK_APP=run.py DEBUG=True python -m flask run --host 127.0.0.1 --port 8080
```

Then open:

```text
http://127.0.0.1:8080/index
```

The PostgreSQL databases must be reachable from the environment where Flask is running.

## Docker Deployment

The included `Dockerfile` builds the Flask application image and runs it with Gunicorn:

```bash
docker build -t span_app .
docker run --env-file .env -p 8080:8080 span_app
```

For production, Lancaster IT can run PostgreSQL as a separate managed service or a separate Docker Compose stack. The Flask container only needs network access to PostgreSQL and the environment variables listed above.

The included `docker-compose.yaml` is a project-local reference and should be reviewed against the target server layout before production use, especially volume paths and PostgreSQL persistence paths.

## Data Locations

Important source and prepared data directories:

- `apps/static/data/lake_district_data/` - Lake District CSV/XLSX metadata and extracted paragraph/place data.
- `apps/static/data/shoah_youtube_transcripts/` - public Shoah YouTube transcript text files.
- `apps/static/data/shoah_youtube_graphs/` - graph data for interview visualizations.
- `apps/static/data/shoah_youtube_sigma_graphs/` - Sigma graph data.
- `apps/static/data/shoah_youtube_journeys/` - journey/timeline data.
- `apps/static/json/` - Lake District map and chart support data.
- `apps/static/span_analysis/` - prepared temporal/spatial testimony analysis chart data and frontend code.
- `apps/services/holocaust_search_component.py` - Holocaust PostgreSQL search SQL builder.

Large runtime databases, generated SQLite files, zip archives, and local secrets are ignored by Git.
Earlier helper scripts and presentation drafts are preserved in the `archive/pre-clean-2026-07-09` branch, but are not part of the clean runtime handoff branch.

## PostgreSQL Notes

The application expects PostgreSQL tables prepared by the project ETL work. The most important logical areas are:

- Lake District paragraph search data.
- Holocaust testimony search documents.
- Holocaust transcript segments, Q/A pairs, interview profiles, and metadata facts.
- Spatial experience and movement-derived tables used by visualizations.

The exact database schema should be maintained alongside the ETL/export process. `docs/holocaust_pgvector_search_schema.sql` contains the pgvector search schema used for Holocaust search.

## Maintenance Notes

- Keep `.env` private and server-specific.
- Do not commit database dumps, `.db` files, `.sqlite3` files, local zips, or generated caches.
- When adding a new visualization, add its route in `apps/main/main_routes.py`, its template in `apps/templates/home/`, and any frontend support files under `apps/static/`.
- When adding a new static dataset, document the source and regeneration process.
- After updating frontend assets, restart the Flask/Gunicorn container so templates and static cache keys are refreshed.

## Repository Structure

A concise directory structure for documentation and ChatGPT prompts is available at:

```text
docs/directory_structure.md
```

## Collaborators and Context

SPAN has been developed in collaboration with researchers associated with Lancaster University, Indiana University, and other Spatial Narratives project partners. The application is intended to support scholarly exploration of location, locale, movement, memory, and sense of place across historical corpora.
