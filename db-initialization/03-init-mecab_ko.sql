SET search_path = public;

-- 1. Mecab C 함수 연결 ($libdir/ts_mecab_ko 경로 사용)
CREATE OR REPLACE FUNCTION ts_mecabko_start(internal, int4) RETURNS internal AS '$libdir/ts_mecab_ko' LANGUAGE 'c' STRICT;
CREATE OR REPLACE FUNCTION ts_mecabko_gettoken(internal, internal, internal) RETURNS internal AS '$libdir/ts_mecab_ko' LANGUAGE 'c' STRICT;
CREATE OR REPLACE FUNCTION ts_mecabko_end(internal) RETURNS void AS '$libdir/ts_mecab_ko' LANGUAGE 'c' STRICT;
CREATE OR REPLACE FUNCTION ts_mecabko_lexize(internal, internal, internal, internal) RETURNS internal AS '$libdir/ts_mecab_ko' LANGUAGE 'c' STRICT;

-- 2. Mecab 구성 등록 (Parser -> Template -> Dictionary -> Configuration)
DO $$
BEGIN
    -- (1) Parser
    IF NOT EXISTS (SELECT 1 FROM pg_ts_parser WHERE prsname = 'korean') THEN
        CREATE TEXT SEARCH PARSER public.korean (
            START    = ts_mecabko_start,
            GETTOKEN = ts_mecabko_gettoken,
            END      = ts_mecabko_end,
            HEADLINE = pg_catalog.prsd_headline,
            LEXTYPES = pg_catalog.prsd_lextype
        );
    END IF;

    -- (2) Template
    IF NOT EXISTS (SELECT 1 FROM pg_ts_template WHERE tmplname = 'mecabko') THEN
        CREATE TEXT SEARCH TEMPLATE public.mecabko (LEXIZE = ts_mecabko_lexize);
    END IF;

    -- (3) Dictionary
    IF NOT EXISTS (SELECT 1 FROM pg_ts_dict WHERE dictname = 'korean_stem') THEN
        CREATE TEXT SEARCH DICTIONARY public.korean_stem (TEMPLATE = public.mecabko);
    END IF;

    -- (4) Configuration ('korean')
    IF NOT EXISTS (SELECT 1 FROM pg_ts_config WHERE cfgname = 'korean') THEN
        CREATE TEXT SEARCH CONFIGURATION public.korean (PARSER = public.korean);
        
        -- Token Mapping
        ALTER TEXT SEARCH CONFIGURATION public.korean ADD MAPPING
            FOR email, url, url_path, host, file, version,
                sfloat, float, int, uint,
                numword, hword_numpart, numhword
            WITH simple;

        ALTER TEXT SEARCH CONFIGURATION public.korean ADD MAPPING
            FOR asciiword, hword_asciipart, asciihword
            WITH english_stem;

        ALTER TEXT SEARCH CONFIGURATION public.korean ADD MAPPING
            FOR word, hword_part, hword
            WITH public.korean_stem;
    END IF;
END $$;

-- 3. 유틸리티 함수 (테스트/디버깅용)
CREATE OR REPLACE FUNCTION mecabko_analyze(text, OUT word text, OUT type text, OUT part1st text, OUT partlast text, OUT pronounce text, OUT conjtype text, OUT conjugation text, OUT basic text, OUT detail text, OUT lucene text) RETURNS SETOF record AS '$libdir/ts_mecab_ko' LANGUAGE 'c' IMMUTABLE STRICT;
CREATE OR REPLACE FUNCTION korean_normalize(text) RETURNS text AS '$libdir/ts_mecab_ko' LANGUAGE 'c' IMMUTABLE STRICT;
CREATE OR REPLACE FUNCTION hanja2hangul(text) RETURNS text AS '$libdir/ts_mecab_ko' LANGUAGE 'c' IMMUTABLE STRICT;