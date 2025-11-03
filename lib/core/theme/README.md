# Theme System - نظام الثيمات

## 🎯 نظرة عامة
نظام شامل لإدارة الثيمات في التطبيق يدعم الوضع الفاتح والداكن مع إمكانية التخصيص.

## 🚀 طرق الاستخدام

### 1. **ThemeHelper - الطريقة الأسهل**
```dart
import 'package:your_app/core/theme/theme_helper.dart';

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.backgroundColor, // استخدام extension
      child: Text(
        'Hello',
        style: TextStyle(color: context.primaryColor),
      ),
    );
  }
}
```

### 2. **ThemeMixin - للـ StatefulWidget**
```dart
import 'package:your_app/core/theme/theme_mixin.dart';

class MyPage extends StatefulWidget {
  @override
  State<MyPage> createState() => _MyPageState();
}

class _MyPageState extends State<MyPage> with ThemeMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text('My Page'),
        backgroundColor: colors.surface,
      ),
      body: Container(
        color: colors.background,
        child: Text(
          'Hello World',
          style: TextStyle(color: colors.primary),
        ),
      ),
    );
  }
}
```

### 3. **ThemeBuilder - للـ Widgets**
```dart
import 'package:your_app/core/theme/theme_helper.dart';

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      builder: (context, theme, colors) {
        return Container(
          color: colors.background,
          child: Text(
            'Hello',
            style: TextStyle(color: colors.primary),
          ),
        );
      },
    );
  }
}
```

### 4. **ThemeConsumer - الطريقة المبسطة**
```dart
import 'package:your_app/core/theme/theme_helper.dart';

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ThemeConsumer(
      builder: (context, colors) {
        return Container(
          color: colors.background,
          child: Text(
            'Hello',
            style: TextStyle(color: colors.primary),
          ),
        );
      },
    );
  }
}
```

### 5. **ThemeHelper مباشرة**
```dart
import 'package:your_app/core/theme/theme_helper.dart';

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: themeHelper.backgroundColor,
      child: Text(
        'Hello',
        style: TextStyle(color: themeHelper.primaryColor),
      ),
    );
  }
}
```

## 🎨 الألوان المتاحة

### **الألوان الأساسية:**
- `colors.primary` - اللون الأساسي
- `colors.accent` - اللون المميز
- `colors.background` - لون الخلفية
- `colors.surface` - لون السطح
- `colors.onSurface` - لون النص على السطح
- `colors.onBackground` - لون النص على الخلفية

### **Extension Methods:**
- `context.primaryColor`
- `context.accentColor`
- `context.backgroundColor`
- `context.surfaceColor`
- `context.onSurfaceColor`
- `context.onBackgroundColor`

## 🔧 التحكم في الثيم

### **تبديل الثيم:**
```dart
// في أي مكان
themeHelper.toggleTheme();

// أو باستخدام mixin
toggleTheme();
```

### **تعيين ثيم محدد:**
```dart
// تعيين الوضع الداكن
themeHelper.setTheme(AppTheme.dark);

// تعيين الوضع الفاتح
themeHelper.setTheme(AppTheme.light);
```

### **فحص نوع الثيم:**
```dart
// فحص إذا كان داكن
if (context.isDark) {
  // كود للوضع الداكن
}

// فحص إذا كان فاتح
if (context.isLight) {
  // كود للوضع الفاتح
}
```

## 📱 أمثلة عملية

### **صفحة كاملة:**
```dart
class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with ThemeMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.surface,
        title: Text(
          'الرئيسية',
          style: TextStyle(color: colors.onSurface),
        ),
        actions: [
          IconButton(
            onPressed: toggleTheme,
            icon: Icon(
              isDark ? Icons.light_mode : Icons.dark_mode,
              color: colors.accent,
            ),
          ),
        ],
      ),
      body: Container(
        color: colors.background,
        child: Column(
          children: [
            // محتوى الصفحة
            Text(
              'مرحباً بك',
              style: TextStyle(
                color: colors.onBackground,
                fontSize: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

### **بطاقة مخصصة:**
```dart
class CustomCard extends StatelessWidget {
  final String title;
  
  const CustomCard({required this.title});

  @override
  Widget build(BuildContext context) {
    return ThemeConsumer(
      builder: (context, colors) {
        return Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: colors.primary.withOpacity(0.1),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            title,
            style: TextStyle(
              color: colors.onSurface,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      },
    );
  }
}
```

## 🎯 أفضل الممارسات

### **1. استخدم Extension Methods:**
```dart
// ✅ جيد
Container(color: context.backgroundColor)

// ❌ تجنب
Container(color: themeHelper.backgroundColor)
```

### **2. استخدم ThemeMixin للصفحات:**
```dart
// ✅ جيد للصفحات
class _MyPageState extends State<MyPage> with ThemeMixin

// ✅ جيد للـ Widgets
class MyWidget extends StatelessWidget
```

### **3. استخدم ThemeConsumer للـ Widgets المعقدة:**
```dart
// ✅ جيد للـ Widgets المعقدة
ThemeConsumer(
  builder: (context, colors) {
    return ComplexWidget(colors: colors);
  },
)
```

## 🔄 التحديث التلقائي

جميع الطرق تدعم التحديث التلقائي عند تغيير الثيم:

- **ThemeMixin:** يحدث تلقائياً مع `setState()`
- **ThemeBuilder:** يحدث تلقائياً
- **ThemeConsumer:** يحدث تلقائياً
- **Extension Methods:** يحدث تلقائياً

## 📝 ملاحظات مهمة

1. **استخدم `ThemeMixin` للصفحات الرئيسية**
2. **استخدم `Extension Methods` للـ Widgets البسيطة**
3. **استخدم `ThemeConsumer` للـ Widgets المعقدة**
4. **تجنب استخدام `ThemeHelper` مباشرة في الـ UI**

## 🚀 البدء السريع

1. أضف import:
```dart
import 'package:your_app/core/theme/theme_helper.dart';
```

2. استخدم في أي widget:
```dart
Container(color: context.backgroundColor)
```

3. للصفحات، أضف mixin:
```dart
class _MyPageState extends State<MyPage> with ThemeMixin
```

هذا كل شيء! 🎉
