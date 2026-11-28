
# apl-source:1
# مثال 6288 — الأعداد التي باقيها 1 عند القسمة على 5
# apl-source:2
# Numbers with remainder 1 mod 5
# apl-source:3
# Demonstrates: متتاليات ونظرية الأعداد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6288-residue-5-1.apl
# apl-source:6

# apl-source:7
# نمر على الأعداد ونحتفظ بما يناسب الباقي
# apl-source:8

# apl-source:9
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:10
  if فعلي != متوقع:
    # apl-source:11
    print("فشل:", اسم)
    # apl-source:12
    print("  متوقع:", متوقع)
    # apl-source:13
    print("  فعلي:", فعلي)
    # apl-source:14
    قياسي_نظام_اخرج(1)
  # apl-source:15
  print("ناجح:", اسم)
# apl-source:16

# apl-source:17
def ف(ن):
  # apl-source:18
  ر = []
  # apl-source:19
  for ي in range(ن):
    # apl-source:20
    if ي % 5 == 1:
      # apl-source:21
      ر = ر + [ي]
  # apl-source:22
  return ر
# apl-source:23

# apl-source:24
تأكد_يساوي(ف(0), [], "حالة 1")
# apl-source:25
تأكد_يساوي(ف(10), [1, 6], "حالة 2")
# apl-source:26
تأكد_يساوي(ف(40), [1, 6, 11, 16, 21, 26, 31, 36], "حالة 3")
# apl-source:27
تأكد_يساوي(ف(75), [1, 6, 11, 16, 21, 26, 31, 36, 41, 46, 51, 56, 61, 66, 71], "حالة 4")
# apl-source:28
