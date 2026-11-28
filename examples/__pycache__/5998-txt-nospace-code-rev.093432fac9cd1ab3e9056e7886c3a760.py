
# apl-source:1
# مثال 5998 — الناتج معكوس بعد أخذ غير المسافات وتحويلها إلى (رقم الحرف)
# apl-source:2
# rev of code applied to nospace chars
# apl-source:3
# Demonstrates: معالجة النصوص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/5998-txt-nospace-code-rev.apl
# apl-source:6

# apl-source:7
# نمر على النص حرفاً حرفاً
# apl-source:8
# نأخذ غير المسافات فقط
# apl-source:9
# ونحوّل كل حرف إلى: رقم الحرف
# apl-source:10
# ثم نحسب: الناتج معكوس
# apl-source:11

# apl-source:12
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:13
  if فعلي != متوقع:
    # apl-source:14
    print("فشل:", اسم)
    # apl-source:15
    print("  متوقع:", متوقع)
    # apl-source:16
    print("  فعلي:", فعلي)
    # apl-source:17
    قياسي_نظام_اخرج(1)
  # apl-source:18
  print("ناجح:", اسم)
# apl-source:19

# apl-source:20
def ف(ن):
  # apl-source:21
  ر = ""
  # apl-source:22
  for خ in ن:
    # apl-source:23
    if خ != " ":
      # apl-source:24
      ر = ر + str(ord(خ))+","
  # apl-source:25
  return ر[::-1]
# apl-source:26

# apl-source:27
تأكد_يساوي(ف("hello world 42"), ",05,25,001,801,411,111,911,111,801,801,101,401", "حالة 1")
# apl-source:28
تأكد_يساوي(ف("apl is fun"), ",011,711,201,511,501,801,211,79", "حالة 2")
# apl-source:29
تأكد_يساوي(ف("a1b2c3"), ",15,99,05,89,94,79", "حالة 3")
# apl-source:30
تأكد_يساوي(ف("the quick brown fox"), ",021,111,201,011,911,111,411,89,701,99,501,711,311,101,401,611", "حالة 4")
# apl-source:31
تأكد_يساوي(ف(""), "", "حالة 5")
# apl-source:32
تأكد_يساوي(ف("zzz yyy xxx"), ",021,021,021,121,121,121,221,221,221", "حالة 6")
# apl-source:33
تأكد_يساوي(ف("data 2026 science"), ",101,99,011,101,501,99,511,45,05,84,05,79,611,79,001", "حالة 7")
# apl-source:34
تأكد_يساوي(ف("programming in arabic"), ",99,501,89,79,411,79,011,501,301,011,501,901,901,79,411,301,111,411,211", "حالة 8")
# apl-source:35
