
# apl-source:1
# مثال 82166 — قائمة: نفلتر اللي آخر رقمها أقل من 5، نحوّل بـالقيمة المطلقة زائد واحد، نفلتر الناتج اللي خارج المدى من -6 إلى 6، ونطلع المجاميع التراكمية
# apl-source:2
# filter smalldig, map absplus, filter result outside, reduce running
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/82166-list2-smalldig-absplus-outside-running.apl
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
      y = abs(x) + 1
      # apl-source:23
      if y > 6 or y < -6:
        # apl-source:24
        r.append(y)
  # apl-source:25
  out = []
  # apl-source:26
  t = 0
  # apl-source:27
  for y in r:
    # apl-source:28
    t = t + y
    # apl-source:29
    out.append(t)
  # apl-source:30
  return out
# apl-source:31
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:32
تأكد_يساوي(ف([29, 12]), [13], "حالة 2")
# apl-source:33
تأكد_يساوي(ف([10, 16, -2, 0, 2]), [11], "حالة 3")
# apl-source:34
تأكد_يساوي(ف([-3, 0, -4, 29, -3]), [], "حالة 4")
# apl-source:35
تأكد_يساوي(ف([27, 16, 22, 14, -1, 22, -1, 8, 28]), [23, 38, 61], "حالة 5")
# apl-source:36
