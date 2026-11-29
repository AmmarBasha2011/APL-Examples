
# apl-source:1
# مثال 89492 — قائمة: نفلتر غير الصفرية، نحوّل بـالضعف، نفلتر الناتج اللي مش من مضاعفات 3، ونطلع القائمة معكوسة
# apl-source:2
# filter nonzero, map double, filter result not3, reduce rev
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/89492-list2-nonzero-double-not3-rev.apl
# apl-source:6

# apl-source:7
# نفلتر العنصر ونحوّله
# apl-source:8
# نفلتر الناتج ونجمعه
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
def ف(a):
  # apl-source:19
  r = []
  # apl-source:20
  for x in a:
    # apl-source:21
    if x != 0:
      # apl-source:22
      y = x * 2
      # apl-source:23
      if y % 3 != 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return r[::-1]
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([20]), [40], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([18, -7, -3, 2, 29, 5, -9]), [10, 58, 4, -14], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([14, 17, 13, -4, 20]), [40, -8, 26, 34, 28], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([16, 0, 1, 8, -9, -4, -8, 18]), [-16, -8, 16, 2, 32], "حالة 5")
# apl-source:31
