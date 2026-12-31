# FRIDAY Search

Bu depo, FRIDAY Android asistanının internet araması için SearXNG tabanlı bir arama servisi kurar.

## Render'a yükleme

1. Bu ZIP dosyasını telefonda çıkar.
2. GitHub'da `friday-search` adında yeni bir **Public** veya **Private** depo oluştur.
3. ZIP içindeki dosyaların tamamını deponun ana dizinine yükle:
   - `Dockerfile`
   - `settings.yml`
   - `render-entrypoint.sh`
   - `render.yaml`
   - `README_TR.md`
4. Render Dashboard → New → Web Service → GitHub deposunu bağla.
5. Render, `Dockerfile` dosyasını algılamalı. Runtime Docker olmalı.
6. Plan olarak Free seç. Ödeme bilgisi/ücretli plan seçme.
7. Deploy tamamlanınca servis adresini kaydet.

`render.yaml` Blueprint kullanılırsa servis adı ve Free plan ayarı dosyadan okunabilir. Render panelindeki plan ve servis ayarlarını deploy öncesi kontrol et.

## JSON API testi

Servis açıldıktan sonra şu biçimde bir adresi tarayıcıda aç:

`https://SENIN-SERVIS-ADRESIN.onrender.com/search?q=turkiye&format=json`

Başarılı yanıtta HTML yerine JSON görünür; JSON içinde `results` dizisi bulunur.

## Önemli notlar

- FRIDAY Search, SearXNG tabanlı bir **meta arama** servisidir; kendi başına tüm interneti tarayıp indekslemez.
- Render Free servisleri boşta kaldığında uykuya geçebilir. İlk istek yavaş gelebilir ve ücretsiz kullanım koşulları değişebilir.
- Bu ilk kurulum test içindir. Herkese açık bir arama uç noktası olacağından, yayına almadan önce erişim kontrolü ve istek sınırları eklenmelidir.
- SearXNG kaynak kodu ve belgeleri: https://docs.searxng.org/
