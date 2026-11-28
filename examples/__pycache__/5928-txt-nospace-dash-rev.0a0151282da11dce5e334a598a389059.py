
# apl-source:1
# مثال 5928 — الناتج معكوس بعد أخذ غير المسافات وتحويلها إلى (حرف مع شرطة)
# apl-source:2
# rev of dash applied to nospace chars
# apl-source:3
# Demonstrates: معالجة النصوص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/5928-txt-nospace-dash-rev.apl
# apl-source:6

# apl-source:7
# نمر على النص حرفاً حرفاً
# apl-source:8
# نأخذ غير المسافات فقط
# apl-source:9
# ونحوّل كل حرف إلى: حرف مع شرطة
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
      ر = ر + خ + "-"
  # apl-source:25
  return ر[::-1]
# apl-source:26

# apl-source:27
تأكد_يساوي(ف("hello world 42"), "-2-4-d-l-r-o-w-o-l-l-e-h", "حالة 1")
# apl-source:28
تأكد_يساوي(ف("apl is fun"), "-n-u-f-s-i-l-p-a", "حالة 2")
# apl-source:29
تأكد_يساوي(ف("a1b2c3"), "-3-c-2-b-1-a", "حالة 3")
# apl-source:30
تأكد_يساوي(ف("the quick brown fox"), "-x-o-f-n-w-o-r-b-k-c-i-u-q-e-h-t", "حالة 4")
# apl-source:31
تأكد_يساوي(ف(""), "", "حالة 5")
# apl-source:32
تأكد_يساوي(ف("zzz yyy xxx"), "-x-x-x-y-y-y-z-z-z", "حالة 6")
# apl-source:33
تأكد_يساوي(ف("data 2026 science"), "-e-c-n-e-i-c-s-6-2-0-2-a-t-a-d", "حالة 7")
# apl-source:34
تأكد_يساوي(ف("programming in arabic"), "-c-i-b-a-r-a-n-i-g-n-i-m-m-a-r-g-o-r-p", "حالة 8")
# apl-source:35
