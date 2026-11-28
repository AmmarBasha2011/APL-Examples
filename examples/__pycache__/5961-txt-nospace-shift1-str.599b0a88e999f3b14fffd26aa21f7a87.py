
# apl-source:1
# مثال 5961 — النص الناتج بعد أخذ غير المسافات وتحويلها إلى (الحرف التالي)
# apl-source:2
# str of shift1 applied to nospace chars
# apl-source:3
# Demonstrates: معالجة النصوص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/5961-txt-nospace-shift1-str.apl
# apl-source:6

# apl-source:7
# نمر على النص حرفاً حرفاً
# apl-source:8
# نأخذ غير المسافات فقط
# apl-source:9
# ونحوّل كل حرف إلى: الحرف التالي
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
      ر = ر + chr(ord(خ) + 1)
  # apl-source:25
  return ر
# apl-source:26

# apl-source:27
تأكد_يساوي(ف("hello world 42"), "ifmmpxpsme53", "حالة 1")
# apl-source:28
تأكد_يساوي(ف("apl is fun"), "bqmjtgvo", "حالة 2")
# apl-source:29
تأكد_يساوي(ف("a1b2c3"), "b2c3d4", "حالة 3")
# apl-source:30
تأكد_يساوي(ف("the quick brown fox"), "uifrvjdlcspxogpy", "حالة 4")
# apl-source:31
تأكد_يساوي(ف(""), "", "حالة 5")
# apl-source:32
تأكد_يساوي(ف("zzz yyy xxx"), "{{{zzzyyy", "حالة 6")
# apl-source:33
تأكد_يساوي(ف("data 2026 science"), "ebub3137tdjfodf", "حالة 7")
# apl-source:34
تأكد_يساوي(ف("programming in arabic"), "qsphsbnnjohjobsbcjd", "حالة 8")
# apl-source:35
