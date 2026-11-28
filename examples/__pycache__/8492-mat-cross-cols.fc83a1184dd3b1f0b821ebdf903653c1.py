
# apl-source:1
# مثال 8492 — مجموع كل عمود لمصفوفة قيمها i*3 - j*2
# apl-source:2
# Matrix cols for cell formula i*3 - j*2
# apl-source:3
# Demonstrates: برمجة متنوعة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8492-mat-cross-cols.apl
# apl-source:6

# apl-source:7
# نبني مصفوفة مربعة حسب الصيغة
# apl-source:8
# ثم نحسب المطلوب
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
def بناء(ن):
  # apl-source:19
  ر = []
  # apl-source:20
  for ي in range(ن):
    # apl-source:21
    س = []
    # apl-source:22
    for ك in range(ن):
      # apl-source:23
      س = س + [ي * 3 - ك * 2]
    # apl-source:24
    ر = ر + [س]
  # apl-source:25
  return ر
# apl-source:26

# apl-source:27
def ف(ق):
  # apl-source:28
  ر = []
  # apl-source:29
  for ك in range(len(ق)):
    # apl-source:30
    م = 0
    # apl-source:31
    for س in ق:
      # apl-source:32
      م = م + س[ك]
    # apl-source:33
    ر = ر + [م]
  # apl-source:34
  return ر
# apl-source:35

# apl-source:36
تأكد_يساوي(ف(بناء(1)), [0], "حجم 1")
# apl-source:37
تأكد_يساوي(ف(بناء(2)), [3, -1], "حجم 2")
# apl-source:38
تأكد_يساوي(ف(بناء(3)), [9, 3, -3], "حجم 3")
# apl-source:39
تأكد_يساوي(ف(بناء(5)), [30, 20, 10, 0, -10], "حجم 5")
# apl-source:40
