-- =============================================================================
-- Astro Herald — add articles.draft for existing D1 / SQLite DBs
-- =============================================================================
-- Fresh installs get `draft` from schema.d1.sql / schema.sqlite.sql.
-- Existing D1 example:
--   npx wrangler d1 execute <DATABASE_NAME> --remote --file=./scripts/migrate-articles-draft.sql
--
-- Values: 0 = published (shown), 1 = draft (hidden from public queries).
-- After DDL, re-run migrate so upserts set `draft` from frontmatter.
--
-- Postgres / Supabase: use schema.postgres.sql / schema.supabase.sql ALTER
--   (`draft boolean not null default false`) or scripts/migrate-pg-scale.sql,
--   and re-apply search_articles / get_archive_years + RLS from schema.supabase.sql.
-- =============================================================================

ALTER TABLE articles ADD COLUMN draft INTEGER NOT NULL DEFAULT 0;

CREATE INDEX IF NOT EXISTS idx_articles_language_draft_slug ON articles(language, draft, slug);
CREATE INDEX IF NOT EXISTS idx_articles_language_draft_published ON articles(language, draft, published_at DESC);
CREATE INDEX IF NOT EXISTS idx_articles_language_draft_year ON articles(language, draft, year DESC);
CREATE INDEX IF NOT EXISTS idx_articles_language_draft_ym ON articles(language, draft, ym DESC);
CREATE INDEX IF NOT EXISTS idx_articles_language_draft_year_month ON articles(language, draft, year DESC, month DESC);
CREATE INDEX IF NOT EXISTS idx_articles_language_draft_rubric ON articles(language, draft, rubric_id);
