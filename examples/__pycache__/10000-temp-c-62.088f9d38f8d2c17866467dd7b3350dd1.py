
# apl-source:1
# مثال 10000 — تحويل 62 سيلسيوس وما بعده إلى فهرنهايت
# apl-source:2
# Celsius 62 onward to Fahrenheit
# apl-source:3
# Demonstrates: تحويلات ومقادير
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/10000-temp-c-62.apl
# apl-source:6

# apl-source:7
# ف = س × 9 ÷ 5 + 32
# apl-source:8
# بالقسمة الصحيحة
# apl-source:9

# apl-source:10
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:11
  if فعلي != متوقع:
    # apl-source:12
    print("فشل:", اسم)
    # apl-source:13
    print("  متوقع:", متوقع)
    # apl-source:14
    print("  فعلي:", فعلي)
    # apl-source:15
    قياسي_نظام_اخرج(1)
  # apl-source:16
  print("ناجح:", اسم)
# apl-source:17

# apl-source:18
def ف(د):
  # apl-source:19
  return (د + 62) * 9 // 5 + 32
# apl-source:20

# apl-source:21
تأكد_يساوي(ف(0), 143, "حالة 1")
# apl-source:22
تأكد_يساوي(ف(10), 161, "حالة 2")
# apl-source:23
تأكد_يساوي(ف(37), 210, "حالة 3")
# apl-source:24
تأكد_يساوي(ف(-5), 134, "حالة 4")
# apl-source:25
