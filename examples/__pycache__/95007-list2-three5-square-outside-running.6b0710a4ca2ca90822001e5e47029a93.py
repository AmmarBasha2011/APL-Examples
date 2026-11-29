
# apl-source:1
# مثال 95007 — قائمة: نفلتر من مضاعفات 3 أو 5، نحوّل بـالتربيع، نفلتر الناتج اللي خارج المدى من -5 إلى 5، ونطلع المجاميع التراكمية
# apl-source:2
# filter three5, map square, filter result outside, reduce running
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95007-list2-three5-square-outside-running.apl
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
    if x % 3 == 0 or x % 5 == 0:
      # apl-source:22
      y = x * x
      # apl-source:23
      if y > 5 or y < -5:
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
تأكد_يساوي(ف([-9, 5]), [81, 106], "حالة 2")
# apl-source:33
تأكد_يساوي(ف([13, 27, 13, 15, -8]), [729, 954], "حالة 3")
# apl-source:34
تأكد_يساوي(ف([-5, 8, 25, -2, 8]), [25, 650], "حالة 4")
# apl-source:35
تأكد_يساوي(ف([5, -5, 19, 18, 3, 13, 6]), [25, 50, 374, 383, 419], "حالة 5")
# apl-source:36
