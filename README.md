# Schneider Vijeo Designer HMI MCP

![TankLevel değişkenine bağlı temsili seviye göstergesi](turkce/ornek.svg)

Bir HMI ekranını Türkçe tarif edin. Asistanınız **Vijeo-Designer 6.3** için bir proje oluşturabilir, değişkenleri ekran nesnelerine bağlayabilir ve panelin önizlemesini çıkarabilir.

**[Kaynak ZIP'ini indir](https://github.com/ufukefekaya-tr/Schneider-Vijeo-HMI-MCP/archive/refs/heads/main.zip)** · [Kurulum](#kurulum) · [Türkçe örnek](#uygulama) · [Hata bildir](https://github.com/ufukefekaya-tr/Schneider-Vijeo-HMI-MCP/issues/new?template=01-turkce.yml) · [Özgün belge](README.upstream.md)

| Başlık | Ayrıntı |
|---|---|
| **Hedef** | Vijeo-Designer 6.3 · klasik HMI |
| **Çıktı** | `.vdz` arşivi ve SVG / PNG önizleme |
| **Bilgisayar** | Windows x64 · ilk deneme için çevrimdışı profil |
| **İlk adım** | Yeni bir deneme arşivinde paneli ve hedef modeli okuyun. |

> **Türkçe topluluk sürümü** · [Ufuk Efe Kaya](https://github.com/ufukefekaya-tr) tarafından hazırlanan kurulum ve kullanım rehberi. MCP sunucusu [jcostasuarez/vijeo-mcp](https://github.com/jcostasuarez/vijeo-mcp) projesinden gelir. Üreticiden bağımsızdır.

## Kurulum

ZIP'i açın veya aşağıdaki komutlarla indirin. ZIP kullandıysanız `README.md` ve `turkce` klasörünü birlikte gördüğünüz dizinde PowerShell açın.

```powershell
git clone https://github.com/ufukefekaya-tr/Schneider-Vijeo-HMI-MCP.git
cd Schneider-Vijeo-HMI-MCP
```

İlk kurulumda şu komutu çalıştırın. Yardımcı, [ana geliştiricinin v1.0.0 Windows paketini](https://github.com/jcostasuarez/vijeo-mcp/releases/download/v1.0.0/vijeo-mcp-1.0.0.zip) indirir ve SHA-256 değerini doğrulayıp `turkce/paket-v1.0.0` altına açar. Vijeo sunucusuyla 32 bit betik yardımcısını aynı klasörde tutar.

```powershell
.\turkce\MCP-Ayar.ps1 -Indir
```

Paketi daha önce açtıysanız yalnızca `.\turkce\MCP-Ayar.ps1` çalıştırın. ZIP dosyasını kendiniz indirdiyseniz ilk kurulumda `-Indir` yerine `-Zip "C:\MCP\vijeo-mcp-1.0.0.zip"` kullanabilirsiniz.

<details>
<summary>Paket sürümü ve SHA-256</summary>

[Kaynak sürüm v1.0.0](https://github.com/jcostasuarez/vijeo-mcp/tree/v1.0.0) · `vijeo-mcp-1.0.0.zip`

```text
65c46333717666a393b965c1525dc13dbd3a892d6c65e235f4156d80373793b6
```

Bu yardımcı hazır Windows paketini kullanır. Bu depodaki kaynak kod ana dalın aşağıda belirtilen tarihli kopyasıdır. Hazır paketin dayandığı revizyon, bu depodaki kaynak sürümünden farklıdır. Özet eşleşmezse dosyayı çalıştırmayın.

</details>

### Yapay zekâ asistanına bağlama

1. [MCP-Ayar.ps1](turkce/MCP-Ayar.ps1) kurulu klasörün tam yolunu kullanarak **JSON** ayarını ekrana yazar. Sunucuyu başlatmaz ve mevcut ayarlarınızı değiştirmez.
2. `mcpServers` kullanan bir istemcide `schneider-vijeo` kaydını mevcut sunucuların yanına ekleyin. TOML kullanan bir istemci için `.\turkce\MCP-Ayar.ps1 -Bicim toml` çalıştırın. Yalnızca istemcinize uygun biçimi kullanın.
3. İstemciyi yeniden başlatın ve `schneider-vijeo` araçlarını kontrol edin. MCP sunucusu yerelde `stdio` üzerinden çalışır. Kullandığınız yapay zekâ hizmetine gönderilen proje içeriğini ayrıca kontrol edin.

[Elle düzenlenebilir JSON örneği](turkce/istemci.json) `C:\MCP\Schneider-Vijeo-HMI-MCP` dizinini varsayar. Yolları kendi klasörünüze uyarlayın. PowerShell betikleri kısıtlıysa kurumunuzun onayladığı kurulum yolunu izleyin.

## Uygulama

### Depo seviye ekranı

> Boş test klasöründe `vdz_project_new` ile `Depo.vdz` oluştur. `vdz_overview` ile panel modelini ve çözünürlüğü göster. `vdz_batch` kullanarak `Depo_v2.vdz` kopyasına `Seviye` adlı bir sayfa, `TankLevel` adlı dahili sayısal değişken ve bu değişkene bağlı 0–100 aralıklı bir çubuk ekle. Önceki dosyayı koru. `project_validate_offline` sonucunu hatalar ve uyarılar olarak ayır. `vdz_panel_render` ile yeni ekranı göster. IDE açma ve panele bağlanma.

**Başarı ölçütü** — Yeni arşiv tekrar okunduğunda sayfa ve değişken bağı görünmeli. Küçük bir ekranda taşan nesneleri önizlemeden kontrol edin. Örnek hedefi gerçek panelinizin sipariş kodu ve çözünürlüğü ile karşılaştırın.

[Orijinal toplu işlem örneği](README.upstream.md#transactional-batch-with-vdz_batch) araçlara verilecek JSON alanlarını gösterir.

## Neyi doğruladık?

Kaynak sürümün dosya motoruyla dört nesne ve bir BOOL içeren `PompaPanel.vdz` üretildi. Windows paketinin SHA-256 değeri ve arşiv içeriği kontrol edildi. Windows üzerinde uçtan uca MCP oturumu, Vijeo derlemesi ve fiziksel panel aktarımı bu denemeye dahil değildi.

## Sorun giderme

- **`project_build` görünmüyor** — Yardımcı `--profile offline` ile başlar. IDE derlemesi için Vijeo-Designer 6.3 kurulu bir bilgisayarda `--profile offline-build` seçin. `vijeo-script-x86.exe` aynı klasörde kalmalıdır.
- **Eksik katalog veya hedef modeli** — `vijeo-mcp.exe --doctor` ile kurulumu denetleyin. Çevrimdışı profilde bazı IDE bileşenleri bulunmayabilir.
- **Panel ailesi** — EcoStruxure Operator Terminal Expert projeleri bu kılavuzun kapsamı dışındadır.

**Güvenli kullanım** — İlk denemede çevrimdışı bir proje kopyası kullanın. Orijinali yedekleyin. Üretilen projeyi yetkili bir mühendis incelemeli. Fiziksel sisteme aktarım bu rehberin kapsamı dışındadır.

## Geri bildirim ve lisans

[Bu depoya Türkçe hata bildirimi açın](https://github.com/ufukefekaya-tr/Schneider-Vijeo-HMI-MCP/issues/new?template=01-turkce.yml). Yazılım sürümünü, kullandığınız istemciyi ve sorunu tekrarlayan adımları paylaşın. Müşteri projesini, özel adresleri ve erişim bilgilerini paylaşmayın.

- **Asıl proje** · [jcostasuarez/vijeo-mcp · cc3a2a86](https://github.com/jcostasuarez/vijeo-mcp/tree/cc3a2a861184d66fa2ada836653c12ca922d2ab0) · vijeo-mcp katkıcıları
- **Değişiklik kaydı · 21 Aralık 2026** · Ufuk Efe Kaya, ana README'yi Türkçe rehberle değiştirdi. Özgün metin [README.upstream.md](README.upstream.md) olarak korundu. Kurulum yardımcısı, örnek görsel, bağlantı ayarı ve Türkçe hata formu eklendi. MCP motoru değiştirilmedi.
- **Lisans** · [MIT](LICENSE). Üretici yazılımları ve markaları kendi hak sahiplerine aittir.
