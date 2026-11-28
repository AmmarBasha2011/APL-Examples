
# apl-source:1
# مثال 6552 — ترتيب بآخر رقم بطريقة الدمج
# apl-source:2
# merge sort lastdigit
# apl-source:3
# Demonstrates: خوارزميات متنوعة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/6552-sort-merge-lastdigit.apl
# apl-source:6

# apl-source:7
# طريقة الدمج مستقرة
# apl-source:8
# المفتاح يحدد الترتيب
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
def مفتاح(خ):
  # apl-source:19
  return abs(خ) % 10
# apl-source:20

# apl-source:21
def ف(ق):
  # apl-source:22
  if len(ق) <= 1:
    # apl-source:23
    return ق
  # apl-source:24
  م = len(ق) // 2
  # apl-source:25
  ي = ف(ق[:م])
  # apl-source:26
  ك = ف(ق[م:])
  # apl-source:27
  ر = []
  # apl-source:28
  أ = 0
  # apl-source:29
  ب = 0
  # apl-source:30
  while أ < len(ي) and ب < len(ك):
    # apl-source:31
    if مفتاح(ك[ب]) < مفتاح(ي[أ]):
      # apl-source:32
      ر = ر + [ك[ب]]
      # apl-source:33
      ب = ب + 1
    # apl-source:34
    else:
      # apl-source:35
      ر = ر + [ي[أ]]
      # apl-source:36
      أ = أ + 1
  # apl-source:37
  return ر + ي[أ:] + ك[ب:]
# apl-source:38

# apl-source:39
تأكد_يساوي(ف([5, 3, 8, -2, 7, 1, 10, -6, 4]), [10, 1, -2, 3, 4, 5, -6, 7, 8], "حالة 1")
# apl-source:40
تأكد_يساوي(ف([12, 9, 15, 3, 3, 6, 0, -9]), [0, 12, 3, 3, 15, 6, 9, -9], "حالة 2")
# apl-source:41
تأكد_يساوي(ف([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]), [10, 1, 2, 3, 4, 5, 6, 7, 8, 9], "حالة 3")
# apl-source:42
تأكد_يساوي(ف([20, -11, 14, 7, -3, 8, 19, 2, 2, 13]), [20, -11, 2, 2, -3, 13, 14, 7, 8, 19], "حالة 4")
# apl-source:43
تأكد_يساوي(ف([]), [], "حالة 5")
# apl-source:44
