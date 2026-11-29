
# apl-source:1
# مثال 95019 — قائمة: نفلتر اللي آخر رقمها أقل من 5، نحوّل بـالتربيع، نفلتر الناتج اللي مربعها أكبر من 5، ونطلع فروق العناصر المتجاورة
# apl-source:2
# filter smalldig, map square, filter result sqgt, reduce diffs
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95019-list2-smalldig-square-sqgt-diffs.apl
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
      y = x * x
      # apl-source:23
      if y * y > 5:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return [r[i + 1] - r[i] for i in range(len(r) - 1)]
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([5]), [], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([27, 21, 26, 15]), [], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([-6, 3, -1, -7, 23, 10]), [520, -429], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([29, 23, 0, 4, 5]), [-513], "حالة 5")
# apl-source:31
