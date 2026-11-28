
# apl-source:1
# مثال 6280 — الأعداد التي باقيها 0 عند القسمة على 3
# apl-source:2
# Numbers with remainder 0 mod 3
# apl-source:3
# Demonstrates: متتاليات ونظرية الأعداد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6280-residue-3-0.apl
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
    if ي % 3 == 0:
      # apl-source:21
      ر = ر + [ي]
  # apl-source:22
  return ر
# apl-source:23

# apl-source:24
تأكد_يساوي(ف(0), [], "حالة 1")
# apl-source:25
تأكد_يساوي(ف(10), [0, 3, 6, 9], "حالة 2")
# apl-source:26
تأكد_يساوي(ف(40), [0, 3, 6, 9, 12, 15, 18, 21, 24, 27, 30, 33, 36, 39], "حالة 3")
# apl-source:27
تأكد_يساوي(ف(75), [0, 3, 6, 9, 12, 15, 18, 21, 24, 27, 30, 33, 36, 39, 42, 45, 48, 51, 54, 57, 60, 63, 66, 69, 72], "حالة 4")
# apl-source:28
