
# apl-source:1
# مثال 5926 — النص الناتج بعد أخذ غير المسافات وتحويلها إلى (حرف مع شرطة)
# apl-source:2
# str of dash applied to nospace chars
# apl-source:3
# Demonstrates: معالجة النصوص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/5926-txt-nospace-dash-str.apl
# apl-source:6

# apl-source:7
# نمر على النص حرفاً حرفاً
# apl-source:8
# نأخذ غير المسافات فقط
# apl-source:9
# ونحوّل كل حرف إلى: حرف مع شرطة
# apl-source:10
# ثم نحسب: النص الناتج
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
  return ر
# apl-source:26

# apl-source:27
تأكد_يساوي(ف("hello world 42"), "h-e-l-l-o-w-o-r-l-d-4-2-", "حالة 1")
# apl-source:28
تأكد_يساوي(ف("apl is fun"), "a-p-l-i-s-f-u-n-", "حالة 2")
# apl-source:29
تأكد_يساوي(ف("a1b2c3"), "a-1-b-2-c-3-", "حالة 3")
# apl-source:30
تأكد_يساوي(ف("the quick brown fox"), "t-h-e-q-u-i-c-k-b-r-o-w-n-f-o-x-", "حالة 4")
# apl-source:31
تأكد_يساوي(ف(""), "", "حالة 5")
# apl-source:32
تأكد_يساوي(ف("zzz yyy xxx"), "z-z-z-y-y-y-x-x-x-", "حالة 6")
# apl-source:33
تأكد_يساوي(ف("data 2026 science"), "d-a-t-a-2-0-2-6-s-c-i-e-n-c-e-", "حالة 7")
# apl-source:34
تأكد_يساوي(ف("programming in arabic"), "p-r-o-g-r-a-m-m-i-n-g-i-n-a-r-a-b-i-c-", "حالة 8")
# apl-source:35
