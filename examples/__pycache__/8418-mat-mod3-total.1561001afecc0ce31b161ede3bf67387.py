
# apl-source:1
# مثال 8418 — مجموع كل الخانات لمصفوفة قيمها (i*2+j) % 3
# apl-source:2
# Matrix total for cell formula (i*2+j) % 3
# apl-source:3
# Demonstrates: برمجة متنوعة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8418-mat-mod3-total.apl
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
      س = س + [(ي * 2 + ك) % 3]
    # apl-source:24
    ر = ر + [س]
  # apl-source:25
  return ر
# apl-source:26

# apl-source:27
def ف(ق):
  # apl-source:28
  م = 0
  # apl-source:29
  for س in ق:
    # apl-source:30
    for خ in س:
      # apl-source:31
      م = م + خ
  # apl-source:32
  return م
# apl-source:33

# apl-source:34
تأكد_يساوي(ف(بناء(1)), 0, "حجم 1")
# apl-source:35
تأكد_يساوي(ف(بناء(2)), 3, "حجم 2")
# apl-source:36
تأكد_يساوي(ف(بناء(3)), 9, "حجم 3")
# apl-source:37
تأكد_يساوي(ف(بناء(5)), 24, "حجم 5")
# apl-source:38
