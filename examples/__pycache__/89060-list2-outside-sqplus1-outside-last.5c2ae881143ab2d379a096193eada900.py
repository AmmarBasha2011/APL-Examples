
# apl-source:1
# مثال 89060 — قائمة: نفلتر اللي خارج المدى من -9 إلى 9، نحوّل بـمربع زائد واحد، نفلتر الناتج اللي خارج المدى من -9 إلى 9، ونطلع آخر عنصر (-1 لو فاضية)
# apl-source:2
# filter outside, map sqplus1, filter result outside, reduce last
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/89060-list2-outside-sqplus1-outside-last.apl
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
    if x > 9 or x < -9:
      # apl-source:22
      y = x * x + 1
      # apl-source:23
      if y > 9 or y < -9:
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
تأكد_يساوي(ف([13, -7]), 170, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([11, 26, 21, 2, 8, -8, 17, 27]), 730, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([22, 14, 11, 27]), 730, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([18, 10, 19, 18, -3, 2, -8, -2]), 325, "حالة 5")
# apl-source:33
