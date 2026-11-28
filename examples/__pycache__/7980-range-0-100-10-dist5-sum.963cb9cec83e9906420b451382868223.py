
# apl-source:1
# مثال 7980 — المجموع من المدى 0 إلى 100 بخطوة 10 بعد (البعد عن 5)
# apl-source:2
# sum over range(0,100,10) mapped by dist5
# apl-source:3
# Demonstrates: برمجة متنوعة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/7980-range-0-100-10-dist5-sum.apl
# apl-source:6

# apl-source:7
# نمشي من البداية إلى النهاية بخطوة ثابتة
# apl-source:8
# ونطبق الدالة على كل قيمة
# apl-source:9
# ثم نختصر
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
def ف():
  # apl-source:20
  ر = []
  # apl-source:21
  خ = 0
  # apl-source:22
  while خ < 100:
    # apl-source:23
    ر = ر + [abs(خ - 5)]
    # apl-source:24
    خ = خ + (10)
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
تأكد_يساوي(ف(), 410, "المدى كله")
# apl-source:31
