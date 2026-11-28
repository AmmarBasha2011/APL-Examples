
# apl-source:1
# مثال 6001 — النص الناتج بعد أخذ حروف أول الأبجدية وتحويلها إلى (رقم الحرف)
# apl-source:2
# str of code applied to early chars
# apl-source:3
# Demonstrates: معالجة النصوص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6001-txt-early-code-str.apl
# apl-source:6

# apl-source:7
# نمر على النص حرفاً حرفاً
# apl-source:8
# نأخذ حروف أول الأبجدية فقط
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
    if خ >= "a" and خ <= "m":
      # apl-source:24
      ر = ر + str(ord(خ))+","
  # apl-source:25
  return ر
# apl-source:26

# apl-source:27
تأكد_يساوي(ف("hello world 42"), "104,101,108,108,108,100,", "حالة 1")
# apl-source:28
تأكد_يساوي(ف("apl is fun"), "97,108,105,102,", "حالة 2")
# apl-source:29
تأكد_يساوي(ف("a1b2c3"), "97,98,99,", "حالة 3")
# apl-source:30
تأكد_يساوي(ف("the quick brown fox"), "104,101,105,99,107,98,102,", "حالة 4")
# apl-source:31
تأكد_يساوي(ف(""), "", "حالة 5")
# apl-source:32
تأكد_يساوي(ف("zzz yyy xxx"), "", "حالة 6")
# apl-source:33
تأكد_يساوي(ف("data 2026 science"), "100,97,97,99,105,101,99,101,", "حالة 7")
# apl-source:34
تأكد_يساوي(ف("programming in arabic"), "103,97,109,109,105,103,105,97,97,98,105,99,", "حالة 8")
# apl-source:35
