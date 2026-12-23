# Kendi Sisteminizle Doğrulama

[← Ana sayfa](../README.md)

Rehberdeki tablo, sütun ve tipleri kendi ERPNext veritabanınızla karşılaştırabilirsiniz.

1. [semayi-listele.sql](semayi-listele.sql) sorgusunu ERPNext veritabanına bağlı bir araçta (`bench --site SITE mariadb`, DBeaver, HeidiSQL) çalıştırın.
2. Sonucu başlıklarıyla CSV olarak kaydedin.
3. Python 3.9 veya üstü yüklüyse karşılaştırın:

```
python dogrulama/karsilastir.py sema.csv
```

Araç; sizde olmayan sütunları ve farklı tipleri `fark-raporu.md` dosyasına yazar. Adları doğrular, açıklamaların doğruluğunu göstermez. Sürüm 15 kullanıyorsanız farkların çoğu [sürüm farkıdır](../erpnext/surum-farklari.md).

## Veritabanına bağlanamıyorsanız

ERPNext'te bir belge açıkken menüden "Customize Form" ekranına geçin; belge türünün alanlarını, adlarını ve türlerini gösterir.

> Sorgu kayıt içeriği okumaz ama şirketinize özel alan adları çıktıda görünebilir. CSV'yi herkese açık paylaşmadan önce gözden geçirin.
