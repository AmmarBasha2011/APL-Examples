
# apl-source:1
# مثال 69833 — قائمة: نفلتر غير الصفرية، نحوّل بـضعف زائد واحد، نفلتر الناتج اللي آخر رقمها أقل من 5، ونطلع الترتيب التصاعدي
# apl-source:2
# filter nonzero, map dplus1, filter result smalldig, reduce asc
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/69833-list2-nonzero-dplus1-smalldig-asc.apl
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
      y = 2 * x + 1
      # apl-source:23
      if abs(y) % 10 < 5:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sorted(r)
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([0, 10, 3]), [21], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([22, 18, 27, 18, 11]), [23], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([5, 5, 18, 29, 29]), [11, 11], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([13, 27, 14, -4, 16, 7, 13]), [33], "حالة 5")
# apl-source:31
