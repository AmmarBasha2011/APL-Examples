
# apl-source:1
# مثال 6006 — النص الناتج بعد أخذ حروف آخر الأبجدية وتحويلها إلى (رقم الحرف)
# apl-source:2
# str of code applied to late chars
# apl-source:3
# Demonstrates: معالجة النصوص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6006-txt-late-code-str.apl
# apl-source:6

# apl-source:7
# نمر على النص حرفاً حرفاً
# apl-source:8
# نأخذ حروف آخر الأبجدية فقط
# apl-source:9
# ونحوّل كل حرف إلى: رقم الحرف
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
    if خ >= "n" and خ <= "z":
      # apl-source:24
      ر = ر + str(ord(خ))+","
  # apl-source:25
  return ر
# apl-source:26

# apl-source:27
تأكد_يساوي(ف("hello world 42"), "111,119,111,114,", "حالة 1")
# apl-source:28
تأكد_يساوي(ف("apl is fun"), "112,115,117,110,", "حالة 2")
# apl-source:29
تأكد_يساوي(ف("a1b2c3"), "", "حالة 3")
# apl-source:30
تأكد_يساوي(ف("the quick brown fox"), "116,113,117,114,111,119,110,111,120,", "حالة 4")
# apl-source:31
تأكد_يساوي(ف(""), "", "حالة 5")
# apl-source:32
تأكد_يساوي(ف("zzz yyy xxx"), "122,122,122,121,121,121,120,120,120,", "حالة 6")
# apl-source:33
تأكد_يساوي(ف("data 2026 science"), "116,115,110,", "حالة 7")
# apl-source:34
تأكد_يساوي(ف("programming in arabic"), "112,114,111,114,110,110,114,", "حالة 8")
# apl-source:35
