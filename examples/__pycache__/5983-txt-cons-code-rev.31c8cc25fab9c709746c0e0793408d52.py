
# apl-source:1
# مثال 5983 — الناتج معكوس بعد أخذ الحروف الساكنة وتحويلها إلى (رقم الحرف)
# apl-source:2
# rev of code applied to cons chars
# apl-source:3
# Demonstrates: معالجة النصوص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/5983-txt-cons-code-rev.apl
# apl-source:6

# apl-source:7
# نمر على النص حرفاً حرفاً
# apl-source:8
# نأخذ الحروف الساكنة فقط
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
    if خ in "bcdfghjklmnpqrstvwxyz":
      # apl-source:24
      ر = ر + str(ord(خ))+","
  # apl-source:25
  return ر[::-1]
# apl-source:26

# apl-source:27
تأكد_يساوي(ف("hello world 42"), ",001,801,411,911,801,801,401", "حالة 1")
# apl-source:28
تأكد_يساوي(ف("apl is fun"), ",011,201,511,801,211", "حالة 2")
# apl-source:29
تأكد_يساوي(ف("a1b2c3"), ",99,89", "حالة 3")
# apl-source:30
تأكد_يساوي(ف("the quick brown fox"), ",021,201,011,911,411,89,701,99,311,401,611", "حالة 4")
# apl-source:31
تأكد_يساوي(ف(""), "", "حالة 5")
# apl-source:32
تأكد_يساوي(ف("zzz yyy xxx"), ",021,021,021,121,121,121,221,221,221", "حالة 6")
# apl-source:33
تأكد_يساوي(ف("data 2026 science"), ",99,011,99,511,611,001", "حالة 7")
# apl-source:34
تأكد_يساوي(ف("programming in arabic"), ",99,89,411,011,301,011,901,901,411,301,411,211", "حالة 8")
# apl-source:35
