
# apl-source:1
# مثال 5931 — النص الناتج بعد أخذ حروف أول الأبجدية وتحويلها إلى (حرف مع شرطة)
# apl-source:2
# str of dash applied to early chars
# apl-source:3
# Demonstrates: معالجة النصوص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/5931-txt-early-dash-str.apl
# apl-source:6

# apl-source:7
# نمر على النص حرفاً حرفاً
# apl-source:8
# نأخذ حروف أول الأبجدية فقط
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
    if خ >= "a" and خ <= "m":
      # apl-source:24
      ر = ر + خ + "-"
  # apl-source:25
  return ر
# apl-source:26

# apl-source:27
تأكد_يساوي(ف("hello world 42"), "h-e-l-l-l-d-", "حالة 1")
# apl-source:28
تأكد_يساوي(ف("apl is fun"), "a-l-i-f-", "حالة 2")
# apl-source:29
تأكد_يساوي(ف("a1b2c3"), "a-b-c-", "حالة 3")
# apl-source:30
تأكد_يساوي(ف("the quick brown fox"), "h-e-i-c-k-b-f-", "حالة 4")
# apl-source:31
تأكد_يساوي(ف(""), "", "حالة 5")
# apl-source:32
تأكد_يساوي(ف("zzz yyy xxx"), "", "حالة 6")
# apl-source:33
تأكد_يساوي(ف("data 2026 science"), "d-a-a-c-i-e-c-e-", "حالة 7")
# apl-source:34
تأكد_يساوي(ف("programming in arabic"), "g-a-m-m-i-g-i-a-a-b-i-c-", "حالة 8")
# apl-source:35
