
# apl-source:1
# مثال 9879 — شريط بعرض 9 من الرمز *
# apl-source:2
# Bar of width 9 using *
# apl-source:3
# Demonstrates: إحصاء وبحث
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/9879-bar-9-42.apl
# apl-source:6

# apl-source:7
# نكرر الرمز بحلقة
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
  ر = ""
  # apl-source:19
  for ي in range(ن):
    # apl-source:20
    ر = ر + "*"
  # apl-source:21
  return ر + "|" + str(9)
# apl-source:22

# apl-source:23
تأكد_يساوي(ف(0), "|9", "حالة 1")
# apl-source:24
تأكد_يساوي(ف(3), "***|9", "حالة 2")
# apl-source:25
تأكد_يساوي(ف(9), "*********|9", "حالة 3")
# apl-source:26
