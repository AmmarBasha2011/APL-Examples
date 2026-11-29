
# apl-source:1
# مثال 86765 — قائمة: نفلتر اللي خارج المدى من -7 إلى 7، نحوّل بـضعف زائد واحد، نفلتر الناتج اللي مش من مضاعفات 3، ونطلع الترتيب التصاعدي
# apl-source:2
# filter outside, map dplus1, filter result not3, reduce asc
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/86765-list2-outside-dplus1-not3-asc.apl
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
      y = 2 * x + 1
      # apl-source:23
      if y % 3 != 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sorted(r)
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([19]), [], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([-6, 27, 8, 29, 18, -5, 28, 29]), [17, 37, 55, 59, 59], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([22, 7, -2, -4, 12, 26, 18]), [25, 37, 53], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([20, 30, 28, 19, -7]), [41, 61], "حالة 5")
# apl-source:31
