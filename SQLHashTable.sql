/* Syntax practice to get better at Hash Tables in SQL */
CREATE TABLE hash_operations (
    operation_id INT PRIMARY KEY AUTO_INCREMENT,
    operation_type VARCHAR(20),
    hash_key INT,
    bucket_id INT,
    item_name VARCHAR(100),
    operation_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO hash_operations
(operation_type, hash_key, bucket_id, item_name)
VALUES
(
    'INSERT',
    55,
    HashKey(55),
    'Rocket-007'
);

SELECT *
FROM hash_operations
ORDER BY operation_id DESC;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT bucket_id) AS occupied_buckets,
    COUNT(DISTINCT bucket_id) AS buckets_used,
    ROUND(COUNT(*) / 10, 2) AS load_factor
FROM hash_table;

SELECT
    bucket_id,

    GROUP_CONCAT(
        CONCAT(
            hash_key,
            ': ',
            item_name
        )
        ORDER BY item_id
        SEPARATOR ' → '
    ) AS bucket_chain

FROM hash_table

GROUP BY bucket_id

ORDER BY bucket_id;
