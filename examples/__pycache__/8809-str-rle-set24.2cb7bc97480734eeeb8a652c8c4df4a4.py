
# apl-source:1
# مثال 8809 — ضغط التكرار (مجموعة اختبار 24)
# apl-source:2
# rle (test set 24)
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8809-str-rle-set24.apl
# apl-source:6

# apl-source:7
# دالة على نص واحد
# apl-source:8
# نختبرها على خمس كلمات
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
  ر = ""
  # apl-source:20
  ي = 0
  # apl-source:21
  while ي < len(ن):
    # apl-source:22
    ك = ي
    # apl-source:23
    while ك < len(ن) and ن[ك] == ن[ي]:
      # apl-source:24
      ك = ك + 1
    # apl-source:25
    ر = ر + ن[ي] + str(ك - ي)
    # apl-source:26
    ي = ك
  # apl-source:27
  return ر
# apl-source:28

# apl-source:29
تأكد_يساوي(ف("python"), "p1y1t1h1o1n1", "حالة 1")
# apl-source:30
تأكد_يساوي(ف("enlist"), "e1n1l1i1s1t1", "حالة 2")
# apl-source:31
تأكد_يساوي(ف("racecar"), "r1a1c1e1c1a1r1", "حالة 3")
# apl-source:32
تأكد_يساوي(ف("galaxy"), "g1a1l1a1x1y1", "حالة 4")
# apl-source:33
تأكد_يساوي(ف("rocket"), "r1o1c1k1e1t1", "حالة 5")
# apl-source:34
