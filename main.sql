CREATE TABLE urls (
    id INT PRIMARY KEY,
    url VARCHAR(255)
);

CREATE TABLE parsed_urls (
    id INT,
    protocol VARCHAR(10),
    domain VARCHAR(255),
    path VARCHAR(255),
    query VARCHAR(255),
    fragment VARCHAR(255),
    FOREIGN KEY (id) REFERENCES urls(id)
);

CREATE FUNCTION parse_url(url VARCHAR(255))
RETURNS TABLE (
    protocol VARCHAR(10),
    domain VARCHAR(255),
    path VARCHAR(255),
    query VARCHAR(255),
    fragment VARCHAR(255)
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        CASE 
            WHEN POSITION('://' IN url) > 0 THEN 
                SPLIT_PART(url, '://', 1)
            ELSE 
                ''
        END,
        CASE 
            WHEN POSITION('://' IN url) > 0 THEN 
                SPLIT_PART(SPLIT_PART(url, '://', 2), '/', 1)
            ELSE 
                SPLIT_PART(url, '/', 1)
        END,
        CASE 
            WHEN POSITION('?' IN url) > 0 AND POSITION('#' IN url) > 0 THEN 
                SPLIT_PART(SUBSTRING(url, POSITION('://' IN url) + 3, POSITION('?' IN url) - POSITION('://' IN url) - 3), '/', 1)
            WHEN POSITION('?' IN url) > 0 THEN 
                SPLIT_PART(SUBSTRING(url, POSITION('://' IN url) + 3, POSITION('?' IN url) - POSITION('://' IN url) - 3), '/', 1)
            WHEN POSITION('#' IN url) > 0 THEN 
                SPLIT_PART(SUBSTRING(url, POSITION('://' IN url) + 3, POSITION('#' IN url) - POSITION('://' IN url) - 3), '/', 1)
            ELSE 
                SPLIT_PART(SUBSTRING(url, POSITION('://' IN url) + 3), '/', 1)
        END,
        CASE 
            WHEN POSITION('?' IN url) > 0 THEN 
                SPLIT_PART(url, '?', 2)
            ELSE 
                ''
        END,
        CASE 
            WHEN POSITION('#' IN url) > 0 THEN 
                SPLIT_PART(url, '#', 2)
            ELSE 
                ''
        END;
END;
$$ LANGUAGE plpgsql;

INSERT INTO urls (id, url) VALUES (1, 'https://example.com/path?a=1&b=2#fragment');

SELECT * FROM parse_url('https://example.com/path?a=1&b=2#fragment');

INSERT INTO parsed_urls (id, protocol, domain, path, query, fragment)
SELECT 1, protocol, domain, path, query, fragment
FROM parse_url('https://example.com/path?a=1&b=2#fragment');

SELECT * FROM parsed_urls;