
# apl-source:1
# مثال 8997 — هل العدد أولي (مجموعة اختبار 12)
# apl-source:2
# prime (test set 12)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8997-num-prime-set12.apl
# apl-source:6

# apl-source:7
# دالة على عدد واحد
# apl-source:8
# نختبرها على خمس قيم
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
def ف(ن):
  # apl-source:19
  if ن < 2:
    # apl-source:20
    return False
  # apl-source:21
  for ي in range(2, ن):
    # apl-source:22
    if ي * ي > ن:
      # apl-source:23
      return True
    # apl-source:24
    if ن % ي == 0:
      # apl-source:25
      return False
  # apl-source:26
  return True
# apl-source:27

# apl-source:28
تأكد_يساوي(ف(104), False, "حالة 1")
# apl-source:29
تأكد_يساوي(ف(180), False, "حالة 2")
# apl-source:30
تأكد_يساوي(ف(163), True, "حالة 3")
# apl-source:31
تأكد_يساوي(ف(10), False, "حالة 4")
# apl-source:32
تأكد_يساوي(ف(174), False, "حالة 5")
# apl-source:33
