CREATE TABLE Words (
    id INTEGER PRIMARY KEY,
    original_word TEXT
);

INSERT INTO Words (original_word)
VALUES
('MARS'),
('EARTH'),
('JUPITER'),
('SATURN'),
('NEPTUNE'),
('JAVASCRIPT');

WITH RECURSIVE ReverseWords(id, original, remaining, reversed) AS (

    SELECT
        id,
        original_word,
        original_word,
        ''

    FROM Words

    UNION ALL

    SELECT
        id,
        original,
        substr(remaining, 2),
        substr(remaining, 1, 1) || reversed

    FROM ReverseWords

    WHERE length(remaining) > 0

)

SELECT
    id,
    original,
    reversed

FROM ReverseWords

WHERE remaining = '';
