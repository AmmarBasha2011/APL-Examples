
# apl-source:1
# مثال 8372 — دمج بالتناوب (الأولى مرتبة)
# apl-source:2
# two lists inter, sort1
# apl-source:3
# Demonstrates: برمجة متنوعة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8372-two-inter-sort1.apl
# apl-source:6

# apl-source:7
# دالة تأخذ قائمتين
# apl-source:8
# وتعالجهما معاً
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
def ف(أ, ب):
  # apl-source:19
  أ = sorted(أ)
  # apl-source:20
  ر = []
  # apl-source:21
  for ي in range(min(len(أ), len(ب))):
    # apl-source:22
    ر = ر + [أ[ي], ب[ي]]
  # apl-source:23
  return ر
# apl-source:24

# apl-source:25
تأكد_يساوي(ف([1, 2, 3, 4, 5], [5, 4, 3, 2, 1]), [1, 5, 2, 4, 3, 3, 4, 2, 5, 1], "حالة 1")
# apl-source:26
تأكد_يساوي(ف([5, 3, 8, 3], [3, 3, 9, 8]), [3, 3, 3, 3, 5, 9, 8, 8], "حالة 2")
# apl-source:27
تأكد_يساوي(ف([10, 20, 30], [10, 0, 30, 40]), [10, 10, 20, 0, 30, 30], "حالة 3")
# apl-source:28
تأكد_يساوي(ف([2, 4, 6, 8, 10, 12], [1, 2, 3]), [2, 1, 4, 2, 6, 3], "حالة 4")
# apl-source:29
تأكد_يساوي(ف([7, 7, 7, 1], [7, 1, 7, 7]), [1, 7, 7, 1, 7, 7, 7, 7], "حالة 5")
# apl-source:30
تأكد_يساوي(ف([9, 8, 7, 6, 5, 4, 3], [4, 5, 6, 7, 8]), [3, 4, 4, 5, 5, 6, 6, 7, 7, 8], "حالة 6")
# apl-source:31
