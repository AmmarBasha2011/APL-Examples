
# apl-source:1
# مثال 77871 — قائمة: نفلتر اللي آخر رقمها أقل من 5، نحوّل بـثلاثة أمثال ناقص واحد، نفلتر الناتج اللي مربعها أكبر من 3، ونطلع الترتيب التصاعدي
# apl-source:2
# filter smalldig, map t3m1, filter result sqgt, reduce asc
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/77871-list2-smalldig-t3m1-sqgt-asc.apl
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
    if abs(x) % 10 < 5:
      # apl-source:22
      y = 3 * x - 1
      # apl-source:23
      if y * y > 3:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sorted(r)
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([29, 18]), [], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([2, 27, 29, 22, 26, 1]), [2, 5, 65], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([9, 6, 16, 26, 12, 20, -3]), [-10, 35, 59], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([17, 26, 27, -5, 2, 19, 9, 18, 5]), [5], "حالة 5")
# apl-source:31
