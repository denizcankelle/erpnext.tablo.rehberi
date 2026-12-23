# Hazır Raporlar

[← Ana sayfa](../../README.md)

| Rapor | Ne gösterir |
|---|---|
| [Müşteri yaşlandırma](01-musteri-yaslandirma.sql) | Açık alacağın vadeye göre 30/60/90 gün dağılımı |
| [Ödenmemiş alış faturaları](02-tedarikci-acik-faturalar.sql) | Tedarikçilere ödenecek faturalar, vade ve gecikme |
| [Cari bakiyeleri](03-cari-bakiye.sql) | Seçilen tarihte müşteri ve tedarikçi bakiyeleri |
| [Mizan](04-mizan.sql) | Hesap bazında devir, borç, alacak ve bakiye |
| [Stok durumu](05-stok-durumu.sql) | Depo bazında eldeki, rezerve, siparişteki miktar ve değer |
| [Açık satış siparişleri](06-acik-satis-siparisleri.sql) | Teslim edilmemiş sipariş miktarı ve tutarı |
| [Açık satınalma siparişleri](07-acik-satinalma-siparisleri.sql) | Gelmemiş sipariş miktarı ve gecikme |
| [Aylık satış](08-aylik-satis.sql) | Ay bazında satış, iade ve net satış |
| [En çok satan ürünler](09-en-cok-satan-urunler.sql) | İadeler düşülmüş miktar ve tutar |
| [Hareketsiz stok](10-hareketsiz-stok.sql) | Uzun süredir çıkışı olmayan stoklar |
| [Açık iş emirleri](11-acik-is-emirleri.sql) | Üretilen, kalan miktar ve gecikme |
| [Vergi hesapları özeti](12-kdv-ozeti.sql) | Ay ve vergi hesabı bazında borç, alacak ve net tutar |
| [Masraf merkezi giderleri](13-masraf-merkezi.sql) | Masraf merkezi ve hesap bazında gider |
| [Yeniden sipariş gereken stoklar](14-kritik-stok.sql) | Öngörülen miktarı sipariş düzeyinin altına inen stoklar |
| [Kasa ve banka bakiyeleri](15-kasa-banka.sql) | Hesap bazında şirket ve hesap para birimiyle bakiye |
| [Fatura ve tahsilat eşleşmesi](16-fatura-tahsilat.sql) | Hangi ödeme veya iade hangi faturayı kapattı |
| [Son kullanma tarihi](17-son-kullanma.sql) | Tarihi geçmiş veya yaklaşan partiler |
| [Proje çalışma saatleri](18-zaman-cizelgesi.sql) | Proje ve çalışan bazında saat, maliyet ve fatura tutarı |
| [Ürün kârlılığı](19-urun-karliligi.sql) | Ürün bazında net satış, maliyet, kâr ve kâr yüzdesi |
| [Stok devir hızı](20-stok-devir-hizi.sql) | Dönem çıkışının ortalama stoka oranı ve stokta kalma günü |
| [Satınalma performansı](21-satinalma-performansi.sql) | Satıcı bazında zamanında teslim, gecikme ve karşılama oranı |
| [KDV kontrolü](22-kdv-kontrolu.sql) | Kayıtlı KDV ile orandan hesaplanan KDV arasındaki farklar |

## Çalıştırmadan önce

- Sorgular **MariaDB** için yazıldı ve sürüm 15 ile 16'da çalışan alanları kullanır.
- Şirket adını ve tarihleri her sorgunun başındaki `p` bölümünden değiştirin. Şirket adları: ``SELECT name FROM `tabCompany` ``.
- Sorgular ERPNext'in yetki kurallarını uygulamaz; bağlanan kişi bütün kayıtları görür. Yalnızca okuma yetkisi olan bir veritabanı kullanıcısı kullanın.
- Frappe Cloud kullanıyorsanız veritabanı erişimini site ayarlarından açmanız gerekir; plana göre değişir.
- Büyük veritabanlarında önce kısa bir tarih aralığıyla deneyin.
- Sorgular gerçek bir ERPNext veritabanında değil, uydurma veriyle MariaDB 10.11 üzerinde sınandı.
