-- Veritabanındaki tabloların sütunlarını listeler (yalnızca okuma).
-- Yalnızca tablo adı, sütun adı, tip ve uzunluk okur; belge, müşteri veya çalışan kaydı OKUMAZ.
-- Sonucu başlıklarıyla CSV olarak kaydedin.
SELECT c.TABLE_NAME AS tablo, c.COLUMN_NAME AS alan, c.DATA_TYPE AS tip,
       CASE WHEN c.DATA_TYPE = 'varchar' THEN c.CHARACTER_MAXIMUM_LENGTH
            WHEN c.DATA_TYPE = 'decimal' THEN CONCAT(c.NUMERIC_PRECISION, ',', c.NUMERIC_SCALE)
            WHEN c.DATA_TYPE IN ('datetime', 'time') THEN c.DATETIME_PRECISION END AS uzunluk,
       c.ORDINAL_POSITION AS sira
FROM information_schema.COLUMNS c
WHERE c.TABLE_SCHEMA = DATABASE() AND c.TABLE_NAME LIKE 'tab%'
ORDER BY c.TABLE_NAME, c.ORDINAL_POSITION;
