<div dir="rtl" align="center">

# Explorer-Settings-Tweaker — تنظیم‌کنندهٔ اکسپلورر

**با یک دابل‌کلیک اکسپلورر حرفه‌ای: بازشدن روی This PC، نمایش پسوند و آیتم مخفی، خاموش‌کردن اخیرها.**

مجموعهٔ ثابت و سلیقه‌ایِ هشت تنظیم کاربری اکسپلورر را روی ویندوز ۱۰ و ۱۱ اعمال می‌کند — دقیقاً همان گزینه‌های پنجرهٔ Folder Options، به‌صورت مقادیر سادهٔ رجیستری HKCU و هیچ چیز دیگر. بعد اکسپلورر را ری‌استارت می‌کند تا تغییرات همان لحظه بنشینند.

[![آفلاین صددرصد](https://img.shields.io/badge/offline-100%25-0b7d72)](#privacy-fa)
[![بدون وابستگی](https://img.shields.io/badge/dependencies-0-2ea44f)](#requirements-fa)
[![بدون داده‌برداری](https://img.shields.io/badge/telemetry-none-0b7d72)](#privacy-fa)
[![فارسی و انگلیسی](https://img.shields.io/badge/i18n-fa%20%C2%B7%20en-d4a72c)](#requirements-fa)
[![مجوز آپاچی ۲](https://img.shields.io/badge/license-Apache--2.0-blue)](#license-fa)

**دانلود مستقیم (V6):** [FileExplorer-Settings.bat](https://github.com/Polaris-Void/Explorer-Settings-Tweaker/releases/download/V6/FileExplorer-Settings.bat)

<div dir="ltr" align="center">

[English](README.md) | فارسی

</div>

</div>

---


## هر هشت تنظیم

<table dir="rtl" width="100%">
<thead><tr><th align="right">تنظیم (Folder Options)</th><th align="right">مقدار اعمال‌شده</th><th align="right">مقدار رجیستری</th></tr></thead>
<tbody>
<tr><td align="right">بازشدن اکسپلورر روی</td><td align="right"><strong>This PC</strong></td><td align="right"><code>LaunchTo = 1</code></td></tr>
<tr><td align="right">نمایش فایل‌های اخیر</td><td align="right">خاموش</td><td align="right"><code>ShowRecent = 0</code></td></tr>
<tr><td align="right">نمایش پوشه‌های پرکاربرد</td><td align="right">خاموش</td><td align="right"><code>ShowFrequent = 0</code></td></tr>
<tr><td align="right">نمایش فایل‌های Office.com</td><td align="right">خاموش</td><td align="right"><code>ShowCloudFilesInQuickAccess = 0</code></td></tr>
<tr><td align="right">نمای فشرده (Compact)</td><td align="right">خاموش</td><td align="right"><code>UseCompactMode = 0</code></td></tr>
<tr><td align="right">چک‌باکس آیتم‌ها</td><td align="right"><strong>روشن</strong></td><td align="right"><code>AutoCheckSelect = 1</code></td></tr>
<tr><td align="right">پسوند نام فایل</td><td align="right"><strong>روشن</strong></td><td align="right"><code>HideFileExt = 0</code></td></tr>
<tr><td align="right">آیتم‌های مخفی</td><td align="right"><strong>روشن</strong></td><td align="right"><code>Hidden = 1</code></td></tr>
</tbody></table>

همهٔ مقادیر زیر
`HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer`
هستند (پنج تای آن‌ها — `LaunchTo` و `UseCompactMode` و `AutoCheckSelect` و
`HideFileExt` و `Hidden` — زیرکلید `Advanced` و سه تای دیگر زیر خود
`Explorer`). پنل ناوبری عمداً دست **نمی‌خورد** —
وضعیتش داخل یک بلاب باینری UI است که عرض پنل را هم نگه می‌دارد. نه کلید
پالیسی، نه مقدار حذف‌شده، نه باینری ShellState/Bags: هشت DWORD که یکی‌یکی
نوشته و گزارش می‌شوند، بعد اکسپلورر ری‌استارت می‌شود (و اگر برنگشت دوباره
راه‌اندازی می‌شود).

## ویژگی‌ها

- ویندوز ۱۰ **و** ۱۱، یک اسکریپت (نمای فشرده و نمایش فایل‌های Office.com
  گزینهٔ ویندوز ۱۱ هستند؛ روی ویندوز ۱۰ مقدارشان نوشته می‌شود ولی اثر
  ظاهری ندارد)
- گزارش `[ OK ]` / `[FAIL]` برای هر مقدار با حکم نهایی
- **بدون حقوق مدیر** — هر هشت مقدار کاربری (HKCU) هستند
- تأیید قبل از هر تغییر، با هشدار اینکه ری‌استارت اکسپلورر پنجره‌هایش را
  می‌بندد و عملیات فایلی در جریان را قطع می‌کند
- مقادیر قبلی در `Explorer-Settings-Previous.reg` در پروفایل شما ذخیره
  می‌شوند (پشتیبان قبلی هرگز بازنویسی نمی‌شود) — برای بازگشت دابل‌کلیک کنید
- ری‌استارت خودکار اکسپلورر با راستی‌آزمایی و راهنمای دستیِ جایگزین
- بچ خالص + `reg.exe`؛ کاملاً آفلاین، بدون وابستگی

<a name="requirements-fa"></a>
## نیازمندی‌ها

ویندوز ۱۰/۱۱. حقوق مدیر لازم نیست و درخواست هم نمی‌شود. اسکریپت در پایان
اکسپلورر را ری‌استارت می‌کند — اول کارتان را در پنجره‌های باز اکسپلورر
ذخیره کنید (بسته می‌شوند و عملیات کپی/انتقال در جریان قطع می‌شود). قبل از
اعمال هر چیز تأیید می‌گیرد.

> ⚠️ **آن را وقتی اجرا کنید که با همان حسابی وارد شده‌اید که می‌خواهید
> تنظیم شود.** این‌ها تنظیمات کاربری (HKCU) هستند و برای حسابی نوشته
> می‌شوند که اسکریپت را اجرا می‌کند.

## استفاده

1. روی `Explorer-Settings-Tweaker.bat` دابل‌کلیک کنید (اسِت ریلیز V6 همان
   اسکریپت با نام `FileExplorer-Settings.bat` است).
2. هشدار را بخوانید و با `Y` تأیید کنید (یا `N` برای لغو با صفر تغییر).
3. نوشتن هر هشت مقدار را ببینید؛ اکسپلورر خودش ری‌استارت می‌شود. مقادیر
   قبلی‌تان در `Explorer-Settings-Previous.reg` در پروفایل شما ذخیره شده‌اند.
4. اکسپلورر را باز کنید — روی This PC فرود می‌آید، با پسوند و چک‌باکس و
   آیتم مخفیِ نمایان و بدون شلوغی اخیرها/پرکاربردها/Office.

## بازگشت

روی فایل `Explorer-Settings-Previous.reg` که اسکریپت در پروفایل شما ذخیره
کرده دابل‌کلیک کنید تا مقادیر قبلی دقیقاً برگردند (مقادیری که قبلاً نبودند
دوباره حذف می‌شوند). یا هر تاگل را از اکسپلورر ← ⋯ ← Options برگردانید.
هیچ چیز با پالیسی قفل نشده و ویندوز بعدش هر انتخابی بکنید همان را نگه می‌دارد.

## سوالات متداول

**حقوق مدیر می‌خواهد؟** نه. مقادیر فقط HKCU هستند، پس اسکریپت با حساب
خودتان اجرا می‌شود و هرگز ارتقا نمی‌خواهد. (نسخه‌های قدیمی بی‌نیاز ارتقا
می‌گرفتند و ممکن بود تنظیمات روی حساب مدیر دیگری بنشینند.)

**نمای پوشه‌هایم خراب می‌شود؟** نه — دادهٔ نمای هر پوشه (ShellState/Bags)
هرگز دست نمی‌خورد.

**به جایی وصل می‌شود؟** هیچ کد شبکه‌ای ندارد.

<a name="privacy-fa"></a>
## حریم خصوصی

کاملاً آفلاین، بدون داده‌برداری. هشت DWORD رجیستری برای حساب شما می‌نویسد،
مقادیر قبلی‌شان را در یک فایل `.reg` در پروفایل‌تان ذخیره می‌کند و اکسپلورر
را ری‌استارت می‌کند — کل ردپایش همین است. خاموش‌کردن اخیرها/
پرکاربردها/Office خودش روی دستگاه مشترک یک برد کوچک حریم خصوصی است.

<a name="license-fa"></a>
## مجوز

تحت [مجوز آپاچی ۲٫۰](LICENSE) منتشر شده است. برای سیاست امنیتی و سلب مسئولیت
حقوقی [SECURITY.md](SECURITY.md) را ببینید؛ مشکلات را از تب Issues گزارش دهید.
