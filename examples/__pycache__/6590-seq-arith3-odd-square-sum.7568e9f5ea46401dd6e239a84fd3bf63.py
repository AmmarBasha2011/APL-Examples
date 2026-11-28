
# apl-source:1
# مثال 6590 — المجموع: من متتالية حسابية بخطوة 3 نأخذ الفردي ثم (مربع)
# apl-source:2
# sum over arith3 sequence, keep odd, map square
# apl-source:3
# Demonstrates: متتاليات ومعالجة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6590-seq-arith3-odd-square-sum.apl
# apl-source:6

# apl-source:7
# نولّد أول ن حد من: متتالية حسابية بخطوة 3
# apl-source:8
# نصفّي ثم نحوّل
# apl-source:9
# ثم نختصر النتيجة
# apl-source:10

# apl-source:11
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:12
  if فعلي != متوقع:
    # apl-source:13
    print("فشل:", اسم)
    # apl-source:14
    print("  متوقع:", متوقع)
    # apl-source:15
    print("  فعلي:", فعلي)
    # apl-source:16
    قياسي_نظام_اخرج(1)
  # apl-source:17
  print("ناجح:", اسم)
# apl-source:18

# apl-source:19
def ف(ن):
  # apl-source:20
  ر = []
  # apl-source:21
  for ي in range(ن):
    # apl-source:22
    خ = 1 + ي * 3
    # apl-source:23
    if خ % 2 == 1:
      # apl-source:24
      ر = ر + [خ * خ]
  # apl-source:25
  م = 0
  # apl-source:26
  for ع in ر:
    # apl-source:27
    م = م + ع
  # apl-source:28
  return م
# apl-source:29

# apl-source:30
تأكد_يساوي(ف(0), 0, "حالة 1")
# apl-source:31
تأكد_يساوي(ف(1), 1, "حالة 2")
# apl-source:32
تأكد_يساوي(ف(5), 219, "حالة 3")
# apl-source:33
تأكد_يساوي(ف(10), 1205, "حالة 4")
# apl-source:34
تأكد_يساوي(ف(15), 5384, "حالة 5")
# apl-source:35
