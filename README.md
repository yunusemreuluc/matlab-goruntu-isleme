# 🖼️ MATLAB Görüntü İşleme

MATLAB kullanılarak gerçekleştirilen temel ve orta düzey görüntü işleme uygulamalarını içeren ders ve ödev çalışmaları.

---

## 📁 İçerik

### 🎓 Ders Çalışmaları

| Dosya | Açıklama |
|-------|----------|
| `ders1.m` | Gradyan gri tonlu görüntü oluşturma (0–255 arası geçiş) |
| `ders2.m` | Matematiksel formülle daire çizimi |
| `ders3.m` | Lena görüntüsünü okuma, boyut bilgisi alma ve RGB kanal ayrıştırma |
| `ders4.m` | Negatif görüntü oluşturma (255 - piksel değeri) |

---

### 📝 Ödev Çalışmaları

| Dosya | Açıklama |
|-------|----------|
| `odev1.m` | Kişisel görüntüyü okuma, piksel değerlerini yazdırma ve RGB kanallarına ayırma |
| `odev2.m` | Kişisel görüntünün negatifini alma |
| `odev3.m` | Manuel formülle RGB → Gri dönüşümü (0.2989R + 0.5870G + 0.1140B) |
| `odev4.m` | Parlaklık artırma ve azaltma işlemleri |
| `odev5.m` | Gri tonlu görüntünün histogramını çıkarma |
| `odev6.m` | Eşikleme (thresholding) ile ikili görüntü oluşturma |
| `odev7.m` | Lineer kontrast germe (contrast stretching) |
| `odev8.m` | Matris dönüşümü ile saat yönünde ve tersine görüntü döndürme |
| `odev9.m` | Döndürme sonrası oluşan alias piksellerini komşu ortalama ile doldurma |
| `odev10.m` | `imrotate` fonksiyonu ile 50 derece döndürme |
| `odev11.m` | 8x8 matrisin tersini hesaplama |
| `odev12.m` | Perspektif dönüşümü (`fitgeotrans` + `imwarp`) |

---

### 🔧 Görüntü İşleme Teknikleri

#### Renk & Parlaklık
| Dosya | Açıklama |
|-------|----------|
| `histogram.m` | Lena görüntüsünün histogram analizi |
| `esikleme.m` | Gri görüntüye eşikleme uygulaması |
| `lineer.m` | Tek aralıklı lineer kontrast artırma |
| `lineermanuel.m` | Çok aralıklı (parçalı) lineer kontrast artırma |
| `Pixelcount.m` | Belirli parlaklık aralığındaki (80–120) piksel sayısını bulma |

#### Geometrik Dönüşümler
| Dosya | Açıklama |
|-------|----------|
| `oteleme.m` | Kaydırma (shear) dönüşümü |
| `dondurme.m` | Matris çarpımı ile görüntü döndürme (30°) |
| `dikeyaynalama.m` | Dikey eksen etrafında aynalama (yatay flip) |
| `olcekleme.m` | Piksel tekrarlama yöntemiyle görüntü büyütme |
| `Tasima.m` | Görüntüyü x ve y ekseninde öteleme |

#### Filtreleme & Gürültü Giderme
| Dosya | Açıklama |
|-------|----------|
| `mean.m` | 3×3 ortalama (mean) filtre uygulaması |
| `median.m` | 3×3 medyan filtre uygulaması |
| `median2.m` | Tuz-biber gürültüsü ekleyip 11×11 medyan filtre ile temizleme |
| `tuzbibermean.m` | Tuz-biber ve Gauss gürültüsüne ortalama filtre uygulaması |
| `grimedyan.m` | Gri görüntüye tuz-biber gürültüsü ekleyip medyan filtre ile giderme |
| `gaussfilter.m` | Manuel 5×5 Gauss filtresi implementasyonu |
| `gaussgul.m` | `imgaussfilt` ile Gauss gürültüsü giderme |
| `gauss.m` | 2D Gauss dağılımının 3D yüzey grafiği |
| `yumusatarakkeskinlestirme.m` | Unsharp masking ile görüntü keskinleştirme |

#### Kenar Algılama
| Dosya | Açıklama |
|-------|----------|
| `Sobel.m` | Sobel operatörü ile kenar algılama |
| `kenaralgilama.m` | Manuel Sobel filtresi (Gx, Gy ve birleşik kenar) |
| `hepsi.m` | Sobel, Prewitt, Roberts, Canny ve LoG kenar algılama karşılaştırması |

#### Morfolojik İşlemler
| Dosya | Açıklama |
|-------|----------|
| `genis1.m` | Eşiklenmiş görüntüye morfolojik genişletme (dilation) |
| `kenaryum.m` | Disk yapı elemanı ile genişletme ve kenar çıkarma |
| `yumurtasayma.m` | Morfolojik aşındırma (erosion) ile yumurta sayma |
| `Siyahlari_Genislet.m` | Siyah pikselleri komşuluk tabanlı genişletme fonksiyonu |
| `OrjinalResimdenGenislemisResmiCikar.m` | Orijinal ve genişletilmiş görüntü arasındaki farkı hesaplama |

#### Yüz & Nesne Algılama
| Dosya | Açıklama |
|-------|----------|
| `tesbityuz.m` | Cascade classifier ile yüz algılama ve kırmızı çerçeve çizme |

---

## 🖼️ Kullanılan Görüntüler

| Dosya | Açıklama |
|-------|----------|
| `lena_color.tiff` | Klasik Lena test görüntüsü (renkli, 512×512) |
| `yumurta.png` | Morfolojik işlemler için yumurta görüntüsü |
| `yunus220912027.png` | Kişisel test görüntüsü |

---

## 🚀 Nasıl Çalıştırılır

1. MATLAB veya [GNU Octave](https://octave.org/) yükleyin.
2. Repoyu klonlayın:
   ```bash
   git clone https://github.com/kullanici-adi/matlab-goruntu-isleme.git
   ```
3. MATLAB'da ilgili `.m` dosyasını açın ve çalıştırın (`F5` veya `Run`).
4. Görüntü dosyalarının (`lena_color.tiff`, `yumurta.png`, `yunus220912027.png`) aynı klasörde olduğundan emin olun.

---

## 🛠️ Gereksinimler

- MATLAB R2018b veya üzeri (ya da GNU Octave 6+)
- Image Processing Toolbox (MATLAB için)
- Computer Vision Toolbox — sadece `tesbityuz.m` için gerekli

---

## 📚 Kapsanan Konular

- Temel görüntü okuma/yazma ve piksel manipülasyonu
- Renk uzayı dönüşümleri (RGB → Gri)
- Histogram analizi
- Geometrik dönüşümler (öteleme, döndürme, ölçekleme, aynalama, perspektif)
- Uzamsal filtreleme (ortalama, medyan, Gauss)
- Kenar algılama (Sobel, Prewitt, Roberts, Canny, LoG)
- Morfolojik görüntü işleme (genişletme, aşındırma)
- Gürültü ekleme ve giderme
- Yüz algılama
