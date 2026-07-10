CREATE EXTENSION IF NOT EXISTS vector;
CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS unaccent;

CREATE TABLE IF NOT EXISTS ht_search_documents (
  search_document_id INT NOT NULL PRIMARY KEY,
  document_type VARCHAR(40) NOT NULL,
  source_table VARCHAR(80) NOT NULL,
  source_id INT NOT NULL,
  file_id INT NOT NULL,
  document_seq INT NOT NULL,
  title TEXT,
  speaker_label VARCHAR(80),
  speaker_role VARCHAR(40),
  person_initials VARCHAR(16),
  content TEXT NOT NULL,
  content_length INT NOT NULL,
  search_tsv tsvector GENERATED ALWAYS AS (
    to_tsvector('english', coalesce(title, '') || ' ' || coalesce(content, ''))
  ) STORED,
  embedding_model VARCHAR(120),
  embedding vector(1536),
  embedding_created_at TIMESTAMPTZ,
  CONSTRAINT chk_search_documents_type
    CHECK (document_type IN ('interview_profile', 'qa_pair', 'metadata_fact')),
  CONSTRAINT fk_search_documents_interviews
    FOREIGN KEY (file_id) REFERENCES ht_interviews(file_id)
    ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS ht_idx_search_documents_file_type
  ON ht_search_documents (file_id, document_type);

CREATE INDEX IF NOT EXISTS ht_idx_search_documents_source
  ON ht_search_documents (source_table, source_id);

CREATE INDEX IF NOT EXISTS ht_idx_search_documents_tsv
  ON ht_search_documents USING GIN (search_tsv);

CREATE INDEX IF NOT EXISTS ht_idx_search_documents_title_trgm
  ON ht_search_documents USING GIN ((lower(coalesce(title, ''))) gin_trgm_ops);

CREATE INDEX IF NOT EXISTS ht_idx_search_documents_content_trgm
  ON ht_search_documents USING GIN ((lower(content)) gin_trgm_ops);

CREATE INDEX IF NOT EXISTS ht_idx_search_documents_embedding_hnsw
  ON ht_search_documents USING hnsw (embedding vector_cosine_ops)
  WHERE embedding IS NOT NULL;

CREATE OR REPLACE FUNCTION ht_vector_search(
  query_embedding vector(1536),
  match_count INT DEFAULT 20,
  filter_document_type TEXT DEFAULT NULL,
  filter_file_id INT DEFAULT NULL
)
RETURNS TABLE (
  search_document_id INT,
  document_type VARCHAR(40),
  source_table VARCHAR(80),
  source_id INT,
  file_id INT,
  title TEXT,
  speaker_label VARCHAR(80),
  speaker_role VARCHAR(40),
  person_initials VARCHAR(16),
  content TEXT,
  similarity DOUBLE PRECISION
)
LANGUAGE sql
STABLE
AS $$
  SELECT
    d.search_document_id,
    d.document_type,
    d.source_table,
    d.source_id,
    d.file_id,
    d.title,
    d.speaker_label,
    d.speaker_role,
    d.person_initials,
    d.content,
    1 - (d.embedding <=> query_embedding) AS similarity
  FROM ht_search_documents d
  WHERE d.embedding IS NOT NULL
    AND (filter_document_type IS NULL OR d.document_type = filter_document_type)
    AND (filter_file_id IS NULL OR d.file_id = filter_file_id)
  ORDER BY d.embedding <=> query_embedding
  LIMIT match_count;
$$;

CREATE OR REPLACE FUNCTION ht_keyword_search(
  search_text TEXT,
  match_count INT DEFAULT 20,
  filter_document_type TEXT DEFAULT NULL,
  filter_file_id INT DEFAULT NULL
)
RETURNS TABLE (
  search_document_id INT,
  document_type VARCHAR(40),
  source_table VARCHAR(80),
  source_id INT,
  file_id INT,
  title TEXT,
  speaker_label VARCHAR(80),
  speaker_role VARCHAR(40),
  person_initials VARCHAR(16),
  content TEXT,
  rank REAL
)
LANGUAGE sql
STABLE
AS $$
  WITH query AS (
    SELECT plainto_tsquery('english', search_text) AS q
  )
  SELECT
    d.search_document_id,
    d.document_type,
    d.source_table,
    d.source_id,
    d.file_id,
    d.title,
    d.speaker_label,
    d.speaker_role,
    d.person_initials,
    d.content,
    ts_rank_cd(d.search_tsv, query.q) AS rank
  FROM ht_search_documents d, query
  WHERE d.search_tsv @@ query.q
    AND (filter_document_type IS NULL OR d.document_type = filter_document_type)
    AND (filter_file_id IS NULL OR d.file_id = filter_file_id)
  ORDER BY rank DESC, d.search_document_id
  LIMIT match_count;
$$;
