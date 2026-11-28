
# apl-source:1
# مثال 6464 — عدد حلول 1س + 4ص = 36
# apl-source:2
# Count solutions of 1x+4y=36
# apl-source:3
# Demonstrates: خوارزميات متنوعة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6464-pairs-1x-4y-36.apl
# apl-source:6

# apl-source:7
# حلقتان متداخلتان على الأعداد غير السالبة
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
  ع = 0
  # apl-source:19
  for س in range(ن + 1):
    # apl-source:20
    for ص in range(ن + 1):
      # apl-source:21
      if 1 * س + 4 * ص == 36:
        # apl-source:22
        ع = ع + 1
  # apl-source:23
  return ع
# apl-source:24

# apl-source:25
تأكد_يساوي(ف(0), 0, "حالة 1")
# apl-source:26
تأكد_يساوي(ف(3), 0, "حالة 2")
# apl-source:27
تأكد_يساوي(ف(10), 3, "حالة 3")
# apl-source:28
تأكد_يساوي(ف(36), 10, "حالة 4")
# apl-source:29
