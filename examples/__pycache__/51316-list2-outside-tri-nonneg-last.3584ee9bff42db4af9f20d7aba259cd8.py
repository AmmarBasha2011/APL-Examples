
# apl-source:1
# مثال 51316 — قائمة: نفلتر اللي خارج المدى من -2 إلى 2، نحوّل بـالعدد المثلثي، نفلتر الناتج غير السالبة، ونطلع آخر عنصر (-1 لو فاضية)
# apl-source:2
# filter outside, map tri, filter result nonneg, reduce last
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/51316-list2-outside-tri-nonneg-last.apl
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
    if x > 2 or x < -2:
      # apl-source:22
      y = x * (x + 1) // 2
      # apl-source:23
      if y >= 0:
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
تأكد_يساوي(ف([29]), 435, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([7, -5, -5, 0, 30, -6, 12]), 78, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([-7, 2, 27, 20, 2, 14]), 105, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([26, -8, -5, 7, 16]), 136, "حالة 5")
# apl-source:33
