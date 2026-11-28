
# apl-source:1
# مثال 7982 — أكبر قيمة من المدى 0 إلى 100 بخطوة 10 بعد (البعد عن 5)
# apl-source:2
# max over range(0,100,10) mapped by dist5
# apl-source:3
# Demonstrates: برمجة متنوعة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/7982-range-0-100-10-dist5-max.apl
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
  if len(ر) == 0:
    # apl-source:26
    return 0
  # apl-source:27
  return max(ر)
# apl-source:28

# apl-source:29
تأكد_يساوي(ف(), 85, "المدى كله")
# apl-source:30
