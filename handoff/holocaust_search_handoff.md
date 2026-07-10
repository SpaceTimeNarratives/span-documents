# Holocaust Search Handoff

Database: PostgreSQL + pgvector
Main search table: ht_search_documents
Runtime search builder: apps/services/holocaust_search_component.py
Schema reference: docs/holocaust_pgvector_search_schema.sql

Core tables:
- ht_interviews
- ht_speakers
- ht_transcript_segments
- ht_qa_pairs
- ht_interview_metadata
- ht_search_documents

The original standalone search helper has been integrated into the Flask app
as `apps/services/holocaust_search_component.py`.

Important functions:
- ht_search_documents_hybrid_statement()
- ht_search_documents_hybrid()

Search result fields used by UI:
- rank
- title
- full_name
- snippet
- document_type
- file_id
- source_table
- source_id

The `snippet` field includes <mark>...</mark> highlights.
Embeddings are not populated yet; current working search is full-text + trigram.
Vector column: ht_search_documents.embedding vector(1536)
