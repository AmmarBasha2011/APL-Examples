
# apl-source:1
# مثال 95017 — قائمة: نفلتر اللي خارج المدى من -7 إلى 7، نحوّل بـثلاثة أمثال ناقص واحد، نفلتر الناتج اللي آخر رقمها أقل من 5، ونطلع المتوسط (قسمة صحيحة)
# apl-source:2
# filter outside, map t3m1, filter result smalldig, reduce avg
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95017-list2-outside-t3m1-smalldig-avg.apl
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
    if x > 7 or x < -7:
      # apl-source:22
      y = 3 * x - 1
      # apl-source:23
      if abs(y) % 10 < 5:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return 0
  # apl-source:27
  return sum(r) // len(r)
# apl-source:28
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([8]), 23, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([12, 3, 0, 5, 3, 22, 29, 16]), 0, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([-2, -6, 10, -5, 21, -5, 1]), 62, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([28, 29, 8, 7, -9, 23, 5, 1]), 53, "حالة 5")
# apl-source:33
