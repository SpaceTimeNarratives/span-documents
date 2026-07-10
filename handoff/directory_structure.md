# SPAN Directory Structure

Use this condensed structure when asking ChatGPT or another reviewer to reason about the SPAN application. It omits virtual environments, caches, local database files, and other ignored runtime artifacts.

```text
span/
├── README.md
├── LICENSE.md
├── Dockerfile
├── docker-compose.yaml
├── env.sample
├── requirements.txt
├── run.py
├── gunicorn-cfg.py
├── config.py
├── apps/
│   ├── __init__.py
│   ├── config.py
│   ├── authentication/
│   │   ├── forms.py
│   │   ├── models.py
│   │   ├── routes.py
│   │   └── util.py
│   ├── home/
│   │   └── routes.py
│   ├── main/
│   │   ├── main_routes.py
│   │   └── routes.py
│   ├── services/
│   │   ├── emotion_service.py
│   │   ├── graph_service.py
│   │   ├── holocaust_search_component.py
│   │   ├── search_service.py
│   │   ├── shoah_youtube_service.py
│   │   ├── spatial_experience_service.py
│   │   └── database/
│   │       └── sqlite_service.py
│   ├── templates/
│   │   ├── accounts/
│   │   ├── home/
│   │   │   ├── index.html
│   │   │   ├── user_guide.html
│   │   │   ├── visualizations.html
│   │   │   ├── ht_index.html
│   │   │   ├── ht_search.html
│   │   │   ├── ht_graph.html
│   │   │   ├── ht_journey.html
│   │   │   ├── ht_movements.html
│   │   │   ├── shoah_youtube.html
│   │   │   ├── spatial_experiences.html
│   │   │   ├── research_chat.html
│   │   │   ├── ld_index.html
│   │   │   ├── ld_search.html
│   │   │   ├── ld_compare.html
│   │   │   └── ld_text_journey.html
│   │   ├── includes/
│   │   │   ├── footer.html
│   │   │   ├── navigation.html
│   │   │   ├── scripts.html
│   │   │   └── sidebar.html
│   │   └── layouts/
│   │       ├── base.html
│   │       └── base-fullscreen.html
│   ├── static/
│   │   ├── assets/
│   │   ├── css/
│   │   ├── js/
│   │   │   ├── graph.js
│   │   │   ├── ht-graph.js
│   │   │   └── viz.js
│   │   ├── json/
│   │   │   ├── Lakes.json
│   │   │   ├── Lakes_towns.json
│   │   │   └── data/
│   │   ├── span_analysis/
│   │   │   ├── span-analysis-charts.css
│   │   │   ├── span-analysis-charts.js
│   │   │   └── data/
│   │   └── data/
│   │       ├── lake_district_data/
│   │       │   ├── data_paragraphs.csv
│   │       │   ├── text_metadata.csv
│   │       │   ├── Full_LD_metadata.csv
│   │       │   └── lake_district_places.csv
│   │       ├── shoah_youtube_transcripts/
│   │       ├── shoah_youtube_graphs/
│   │       ├── shoah_youtube_sigma_graphs/
│   │       ├── shoah_youtube_journeys/
│   │       └── shoah_youtube_movements.json
├── docs/
│   ├── holocaust_pgvector_search_schema.sql
│   ├── holocaust_search_handoff.md
│   └── directory_structure.md
├── .dockerignore
└── .gitignore
```

## Runtime Artifacts Not Included

The following are intentionally excluded from Git and should be handled separately by the server/IT team:

```text
.env
.venv/
__pycache__/
*.pyc
*.db
*.sqlite3
*.zip
database/
apps/database/*.db
apps/home/database/
apps/database/csv/*.tsv
```

## Short Architectural Summary

```text
Browser
  -> Flask/Gunicorn app container
      -> Jinja templates in apps/templates/
      -> static assets and prepared CSV/JSON data in apps/static/
      -> service modules in apps/services/
      -> PostgreSQL search/visualization tables via psycopg2
  -> separate PostgreSQL container/service
      -> Lake District search tables
      -> Holocaust/Shoah testimony search and visualization tables
```
