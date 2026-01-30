SET search_path = public;

-- RRF(Reciprocal Rank Fusion) 계산 함수
CREATE OR REPLACE FUNCTION calculate_rrf(rank1 int, rank2 int, k int DEFAULT 60)
RETURNS float8 AS $$
BEGIN
    RETURN (COALESCE(1.0 / (k + rank1), 0.0) + COALESCE(1.0 / (k + rank2), 0.0));
END;
$$ LANGUAGE plpgsql IMMUTABLE;