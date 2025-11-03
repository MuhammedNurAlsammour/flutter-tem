# Coder Card Categories Widget

Bu widget, kategorileri grid formatında gösteren yeniden kullanılabilir bir Flutter widget'ıdır. Özellikle e-ticaret, hizmet platformları ve kategorik içerik gösterimi için tasarlanmıştır.

## Özellikler

- ✅ Grid layout ile esnek sütun sayısı
- ✅ Özelleştirilebilir kart tasarımı
- ✅ İkon desteği ve renkli kategoriler
- ✅ Arapça metin desteği
- ✅ Responsive tasarım
- ✅ Tıklama olayları
- ✅ Material Design 3 uyumlu

## Kullanım

### Basit Kullanım

```dart
import 'package:flutter/material.dart';
import 'path/to/coder_card_categories_widget.dart';

class MyPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CoderCardCategoriesWidget(
        categories: SampleCategories.sampleCategories,
      ),
    );
  }
}
```

### Özelleştirilmiş Kullanım

```dart
CoderCardCategoriesWidget(
  categories: myCategories,
  crossAxisCount: 3,              // 3 sütun
  childAspectRatio: 0.9,          // Kart oranı
  borderRadius: 20.0,             // Köşe yuvarlaklığı
  elevation: 4.0,                 // Gölge derinliği
  padding: EdgeInsets.all(20),    // Dış boşluk
  cardPadding: EdgeInsets.all(12), // Kart iç boşluğu
)
```

## Parametreler

| Parametre | Tip | Varsayılan | Açıklama |
|-----------|-----|------------|----------|
| `categories` | `List<CategoryModel>` | - | Gösterilecek kategoriler |
| `crossAxisCount` | `int` | `4` | Grid sütun sayısı |
| `childAspectRatio` | `double` | `0.8` | Kart en/boy oranı |
| `padding` | `EdgeInsetsGeometry?` | `EdgeInsets.all(16)` | Widget dış boşluğu |
| `cardPadding` | `EdgeInsetsGeometry?` | `EdgeInsets.all(16)` | Kart iç boşluğu |
| `elevation` | `double?` | `2.0` | Kart gölge derinliği |
| `borderRadius` | `double` | `16.0` | Kart köşe yuvarlaklığı |
| `onCategoryTap` | `VoidCallback?` | `null` | Genel tıklama olayı |

## CategoryModel

```dart
CategoryModel(
  id: 'unique_id',
  name: 'Kategori Adı',
  icon: Icons.category,
  iconColor: Colors.blue,
  description: 'Açıklama (opsiyonel)',
  onTap: () => print('Tıklandı'),
)
```

## Örnek Kategoriler

Widget içinde hazır örnek kategoriler bulunmaktadır:

- نجارة (Marangozluk)
- المناطق السياحية (Turist Bölgeleri)
- القنصليات (Konsolosluklar)
- دكتور بيطري (Veteriner)
- حدادة و المنيوم (Demircilik & Alüminyum)
- دهانات (Boyalar)
- الوزارات (Bakanlıklar)
- طاقة شمسية (Güneş Enerjisi)

## Tema Uyumluluğu

Widget, Flutter'ın tema sistemini kullanır ve otomatik olarak light/dark mode'a uyum sağlar.

## Lisans

Bu widget, MIT lisansı altında lisanslanmıştır.
