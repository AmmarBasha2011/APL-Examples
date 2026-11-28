
# apl-source:1
# مثال 8387 — الدمج ثم الترتيب (الأولى مرتبة)
# apl-source:2
# two lists concat, sort1
# apl-source:3
# Demonstrates: برمجة متنوعة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/8387-two-concat-sort1.apl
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
  ر = sorted(أ + ب)
  # apl-source:21
  return ر
# apl-source:22

# apl-source:23
تأكد_يساوي(ف([1, 2, 3, 4, 5], [5, 4, 3, 2, 1]), [1, 1, 2, 2, 3, 3, 4, 4, 5, 5], "حالة 1")
# apl-source:24
تأكد_يساوي(ف([5, 3, 8, 3], [3, 3, 9, 8]), [3, 3, 3, 3, 5, 8, 8, 9], "حالة 2")
# apl-source:25
تأكد_يساوي(ف([10, 20, 30], [10, 0, 30, 40]), [0, 10, 10, 20, 30, 30, 40], "حالة 3")
# apl-source:26
تأكد_يساوي(ف([2, 4, 6, 8, 10, 12], [1, 2, 3]), [1, 2, 2, 3, 4, 6, 8, 10, 12], "حالة 4")
# apl-source:27
تأكد_يساوي(ف([7, 7, 7, 1], [7, 1, 7, 7]), [1, 1, 7, 7, 7, 7, 7, 7], "حالة 5")
# apl-source:28
تأكد_يساوي(ف([9, 8, 7, 6, 5, 4, 3], [4, 5, 6, 7, 8]), [3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9], "حالة 6")
# apl-source:29
