
# apl-source:1
# مثال 73694 — قائمة: نفلتر اللي قيمتها المطلقة أقل من 5، نحوّل بـالتربيع، نفلتر الناتج اللي باقي قسمتها على 7 أقل من 3، ونطلع أصغر قيمة (صفر لو فاضية)
# apl-source:2
# filter abslt, map square, filter result mod7, reduce min
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/73694-list2-abslt-square-mod7-min.apl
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
    if abs(x) < 5:
      # apl-source:22
      y = x * x
      # apl-source:23
      if y % 7 < 3:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return 0
  # apl-source:27
  return min(r)
# apl-source:28
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([-1, 10]), 1, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([2, 19, 13, 11, 7, 18]), 0, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([0, 8, 10, 24, 22, 22, 19]), 0, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([27, 27, 28, 5, -9, 3, 6]), 9, "حالة 5")
# apl-source:33
