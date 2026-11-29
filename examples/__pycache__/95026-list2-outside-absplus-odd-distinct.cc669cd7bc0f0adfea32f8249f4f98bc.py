
# apl-source:1
# مثال 95026 — قائمة: نفلتر اللي خارج المدى من -9 إلى 9، نحوّل بـالقيمة المطلقة زائد واحد، نفلتر الناتج الفردية، ونطلع عدد القيم المختلفة
# apl-source:2
# filter outside, map absplus, filter result odd, reduce distinct
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95026-list2-outside-absplus-odd-distinct.apl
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
      y = abs(x) + 1
      # apl-source:23
      if y % 2 == 1:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len(set(r))
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([22, -2, -9]), 1, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([16, 26, -5, -4, -4, 19, -5, 16]), 2, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([11, -1, -7, 28, 27, 7, 30]), 2, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([1, -7, -2, 10, 9, 8, 6]), 1, "حالة 5")
# apl-source:31
