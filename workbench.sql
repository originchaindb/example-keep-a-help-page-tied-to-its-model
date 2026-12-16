-- Keep a help page tied to its model
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.repairs (id TEXT PRIMARY KEY, body TEXT, model TEXT);

INSERT INTO unishop.repairs VALUES ('A', 'reset the clock', 'K2'), ('B', 'reset the timer', 'K3'), ('C', 'set the colour', 'K2');

SELECT id, model
FROM unishop.repairs
WHERE body LIKE '%reset%'
ORDER BY id;

SELECT id, body
FROM unishop.repairs
WHERE body LIKE '%reset%'
AND model = 'K2';
