
# apl-source:1
# مثال 86794 — قائمة: نفلتر اللي باقي قسمتها على 7 أقل من 3، نحوّل بـالعدد زائد مربعه، نفلتر الناتج غير الصفرية، ونطلع آخر عنصر (-1 لو فاضية)
# apl-source:2
# filter mod7, map sqsum, filter result nonzero, reduce last
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/86794-list2-mod7-sqsum-nonzero-last.apl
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
    if x % 7 < 3:
      # apl-source:22
      y = x + x * x
      # apl-source:23
      if y != 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return -1
  # apl-source:27
  return r[len(r) - 1]
# apl-source:28
تأكد_يساوي(ف([]), -1, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([17]), -1, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([3, 9, 26, -8, 18, 23, 18]), 552, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([17, 9, 10, 13, 14, 20, -7, 0]), 42, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([-2, 27, -6, 24, 29, 13, -5]), 20, "حالة 5")
# apl-source:33
