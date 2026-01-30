-- DB 접속 및 스키마 설정
SET search_path = public;

-- 확장 프로그램 설치
-- pg_textsearch: BM25 검색 기능
CREATE EXTENSION IF NOT EXISTS pg_textsearch SCHEMA public;

-- vector: 임베딩 벡터 저장 기능
CREATE EXTENSION IF NOT EXISTS vector;

COMMENT ON EXTENSION pg_textsearch IS 'BM25 scoring for full-text search';