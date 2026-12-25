[English](en/README.md)

# ERPNext Tablo Rehberi

Açık kaynaklı ERPNext programının veritabanı (MariaDB) için modüllere ayrılmış Türkçe başvuru kaynağı. 531 tablo ve 8.727 alan; tipleri, açıklamaları, kodları ve ilişkileriyle burada. Sürüm 16'ya göre hazırlandı, sürüm 15 farkları işaretlendi.

> **Not:** Açıklamalar yapay zekâ yardımıyla hazırlanmıştır. Bu proje ERPNext'in resmî dokümanı değildir ve hata içerebilir. Tablolar sürüme ve yüklü uygulamalara göre değişir; kullanmadan önce kendi sisteminizde kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/erpnext.tablo.rehberi/)** (telefonda da çalışır). Şirket adınızı yazınca hazır sorgular ona göre değişir.

## Modüller

| Modül | Tablo sayısı |
|---|---|
| [Genel Muhasebe](moduller/01-genel-muhasebe.md) | 50 |
| [Fatura ve Vergi](moduller/02-fatura-vergi.md) | 41 |
| [Ödeme ve Banka](moduller/03-odeme-banka.md) | 44 |
| [Perakende Satış (POS)](moduller/04-perakende.md) | 23 |
| [Fiyat ve İskonto](moduller/05-fiyat-iskonto.md) | 22 |
| [Satış](moduller/06-satis.md) | 30 |
| [CRM](moduller/07-crm.md) | 26 |
| [Satınalma](moduller/08-satinalma.md) | 20 |
| [Stok Tanımları](moduller/09-stok-tanim.md) | 30 |
| [Stok Hareketleri ve Depo](moduller/10-stok-hareket.md) | 42 |
| [Kalite](moduller/11-kalite.md) | 21 |
| [Üretim](moduller/12-uretim.md) | 45 |
| [Fason Üretim](moduller/13-fason.md) | 13 |
| [Duran Varlık](moduller/14-duran-varlik.md) | 26 |
| [Proje ve Zaman Çizelgesi](moduller/15-proje.md) | 14 |
| [Servis ve Bakım](moduller/16-servis.md) | 18 |
| [Şirket ve Çalışanlar](moduller/17-sirket-personel.md) | 19 |
| [Adres, Kişi ve İletişim](moduller/18-adres-iletisim.md) | 20 |
| [Sistem, Yetki ve İş Akışı](moduller/19-sistem.md) | 27 |

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/erpnext.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç: en çok kullanılan tablolar, temel kavramlar ve kod listeleri](erpnext/tablolar.md)
- [Hazır raporlar](erpnext/raporlar/README.md): yaşlandırma, cari bakiye, mizan, stok, açık siparişler, aylık satış, hareketsiz stok, iş emirleri, vergi, masraf merkezi, kârlılık, stok devir hızı, satınalma performansı, KDV kontrolü ve diğerleri
- Nasıl yapılır? [ERPNext müşteri ve tedarikçi bakiyesi sorgusu](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/erpnext-cari-bakiye.html), [ERPNext satış faturası ve satırları sorgusu](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/erpnext-satis-faturalari.html), [ERPNext stok miktarı hangi tabloda?](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/erpnext-stok-miktari.html)
- [Sürüm farkları: 15 ve 16](erpnext/surum-farklari.md)
- [Tablo ilişki şeması](erpnext/iliski-semasi.md) ([sitede görün](https://denizcankelle.github.io/erp.tablo.rehberi/sema/erpnext.html))
- [Sık yapılan hatalar](erpnext/sik-yapilan-hatalar.md)
- [Kendi sisteminizle doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Bütün programlarda birden arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

Claude gibi yapay zekâ araçları tablo ve alan adlarını doğrudan bu rehberden okuyabilir: [yapay zekâ bağlantısı (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md)

## Okuma notları

- **Tablo adı:** belge türünün adının başına `tab` eklenir ve ters tırnak içinde yazılır: `` `tabSales Invoice` ``.
- **Onay durumu:** `docstatus` 0 taslak, 1 onaylı, 2 iptal demektir.
- **Tekrar yazılmayan sütunlar:** `creation`, `modified`, `owner`, `modified_by` her tabloda vardır. `_user_tags`, `_comments`, `_assign` ve `_liked_by` sistem sütunları da bazı tablolarda bulunur.
- **Kodlar:** parantez içinde önce veritabanındaki İngilizce değer, sonra Türkçesi yazar.
- **Şirket para birimi:** `base_` ile başlayan tutarlar şirketin, diğerleri belgenin para birimindedir.
- **Alınmayanlar:** tek kayıtlı ayar belgeleri (`tabSingles` içinde durur), sanal belgeler, ülkeye özel tablolar, EDI, telefon ve portal tabloları. ERPNext'in altındaki Frappe çerçevesinden yalnızca raporlarda işe yarayan tablolar alındı; `tabDocType` tablosunun da yalnızca ana alanları vardır.
- **İnsan kaynakları ve bordro** sürüm 14'ten beri ayrı bir uygulamadır (Frappe HR), tabloları burada yoktur.
- Örnek sorgular MariaDB içindir ve yalnızca okuma yapar.

## Nasıl hazırlandı?

Tablo, alan, tip, kod ve ilişkiler ERPNext ve Frappe'nin belge türü tanımlarından (JSON) bir betikle okundu; tipler Frappe'nin MariaDB tip eşlemesine göre yazıldı. Hazır raporlar, bu tanımlardan kurulan tablolarda uydurma veriyle MariaDB 10.11 üzerinde çalıştırıldı ve sonuçlar elle hesaplanan değerlerle karşılaştırıldı. Kurulu bir ERPNext veritabanıyla karşılaştırma yapılmadı; bunun için [doğrulama aracını](dogrulama/README.md) kullanabilirsiniz.

## Kaynaklar

- [frappe/erpnext](https://github.com/frappe/erpnext), `version-16` (16.64.0) ve `version-15` (15.129.3) dalları, GNU GPL v3
- [frappe/frappe](https://github.com/frappe/frappe), `version-16` (16.68.0) ve `version-15` (15.132.1) dalları, MIT

Yalnızca ad, tip, kod ve ilişki gibi olgular alındı. Türkçe açıklamalar ve sorgular bu rehber için yazıldı; kaynaktan kod, yardım metni veya çeviri kopyalanmadı.

## Katkı

Eksik veya hatalı bir açıklama görürseniz [düzeltme formunu](https://github.com/denizcankelle/erpnext.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek şirket verisi, şifre veya bağlantı bilgisi paylaşmayın. Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır.

## Lisans

[Apache 2.0](LICENSE). Bildirimler [NOTICE](NOTICE) dosyasındadır.

ERPNext ve Frappe, Frappe Technologies Pvt. Ltd. şirketinin markalarıdır. Bu proje Frappe Technologies ile bağlantılı değildir.
