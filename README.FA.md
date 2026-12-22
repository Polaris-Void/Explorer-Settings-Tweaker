[English](README.md) | فارسی

# پیکربندی تنظیمات فایل اکسپلورر ویندوز (Windows File Explorer Settings Configurator)

یک بچ‌اسکریپت (Batch Script) سبک و دارای ارتقای خودکار دسترسی که با یک کلیک، تنظیمات مناسب حریم خصوصی و کاربران حرفه‌ای را در File Explorer اعمال می‌کند؛ آن هم فقط با دستورات بومی رجیستری.

این اسکریپت File Explorer را روی **This PC** باز می‌کند، پیشنهادهای فایل‌های اخیر، پوشه‌های پرکاربرد و فایل‌های ابری را خاموش می‌کند، و چک‌باکس آیتم‌ها، پسوند فایل‌ها و آیتم‌های مخفی را فعال می‌کند — سپس اکسپلورر را ری‌استارت می‌کند تا تغییرات بلافاصله اعمال شوند.

---

## ✨ قابلیت‌ها و ویژگی‌ها

- 🛠️ **۱۰۰٪ بومی و مستقل:** استفاده مستقیم از ابزارهای داخلی ویندوز (`reg`، `taskkill` و `PowerShell` برای ارتقای دسترسی) بدون هیچ وابستگی خارجی.
- 🔑 **ارتقای خودکار دسترسی (Auto-Elevation):** در صورت اجرا نشدن به صورت Administrator، پیام UAC را برای دریافت دسترسی مدیریتی به صورت خودکار باز می‌کند.
- 🎯 **تغییرات دقیق و حداقلی:** فقط هشت مقدار سطح کاربر (`HKCU`) نوشته می‌شود. بدون کلید Policy، بدون حذف مقدار، و بدون دستکاری مقادیر باینری `ShellState` / `Bags` / `BagMRU`.
- 🔒 **متمرکز بر حریم خصوصی:** گزینه‌های *Recent files*، *Frequent folders* و *Office.com files* در Quick Access غیرفعال می‌شوند.
- ⚡ **اعمال فوری:** فایل `explorer.exe` به صورت خودکار ری‌استارت می‌شود و اجرای مجدد آن بررسی می‌گردد.
- 🎨 **محیط خط فرمان شفاف:** دارای برچسب‌های وضعیتی (`[ OK ]`، `[FAIL]`، `[WARNING]`) و بسته شدن خودکار پس از ۵ ثانیه.
- 🛡️ **ایمن و مطمئن:** پیگیری موفقیت هر مقدار به‌صورت جداگانه، گزارش نهایی و راهنمای جایگزین در صورت ری‌استارت نشدن اکسپلورر.

---

## ⚙️ تنظیمات اعمال‌شده

| تب | گزینه | وضعیت |
| --- | --- | --- |
| General | Open File Explorer to | **This PC** |
| General | Show recently used files | ❌ خاموش |
| General | Show frequently used folders | ❌ خاموش |
| General | Show files from Office.com | ❌ خاموش |
| View | Compact view | ❌ خاموش |
| View | Item check boxes | ✅ روشن |
| View | File name extensions | ✅ روشن |
| View | Hidden items | ✅ روشن |

> **نکته:** گزینه *Navigation pane* عمداً **تغییر داده نمی‌شود**. وضعیت آن در یک بلوک باینری رابط کاربری (`PageSpaceControlSizer`) ذخیره می‌شود که عرض پنل را هم نگه می‌دارد و دستکاری آن می‌تواند روی تنظیمات نامرتبط اثر بگذارد. این گزینه به صورت پیش‌فرض فعال است.

### مقادیر رجیستری نوشته‌شده

| کلید | مقدار | داده |
| --- | --- | --- |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` | `LaunchTo` | `1` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer` | `ShowRecent` | `0` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer` | `ShowFrequent` | `0` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer` | `ShowCloudFilesInQuickAccess` | `0` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` | `UseCompactMode` | `0` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` | `AutoCheckSelect` | `1` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` | `HideFileExt` | `0` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` | `Hidden` | `1` |

---

## 📋 پیش‌نیازهای سیستم

- **سیستم‌عامل:** ویندوز 10 یا ویندوز 11.
- **سطح دسترسی:** دسترسی Administrator (اسکریپت این کار را به صورت خودکار انجام می‌دهد).
- **پاورشل (PowerShell):** برای بالا بردن خودکار دسترسی (UAC Elevation) در سیستم فعال باشد.

---

## 🚀 راهنمای استفاده

1. فایل **`Explorer-Settings-Tweaker.bat`** را دانلود کنید.
2. روی فایل دو بار کلیک کنید.
3. در صورت نمایش پنجره UAC، دسترسی ادمین را تأیید کنید.
4. اسکریپت تنظیمات را اعمال می‌کند، فایل اکسپلورر را ری‌استارت می‌کند و پس از ۵ ثانیه خودکار بسته می‌شود.

> **مهم:** اسکریپت را در حالتی اجرا کنید که با همان حساب کاربری که می‌خواهید تنظیم شود وارد ویندوز شده‌اید. تنظیمات در `HKCU` نوشته می‌شود که متعلق به حسابی است که اسکریپت را ارتقا می‌دهد. اگر پنجره UAC را با یک حساب ادمین *دیگر* تأیید کنید، تنظیمات برای همان حساب اعمال می‌شود.

---

## ↩️ بازگرداندن تغییرات

برای بازگشت به حالت پیش‌فرض ویندوز، گزینه‌ها را به صورت دستی از مسیر **File Explorer → ⋯ → Options** (تب‌های *General* و *View*) تغییر دهید، یا مقادیر فهرست‌شده در بالا را به مقدار پیش‌فرض ویندوز برگردانید.
