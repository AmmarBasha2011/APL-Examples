
# apl-source:1
# مثال 51932 — قائمة: نفلتر اللي مربعها أكبر من 8، نحوّل بـباقي القسمة على 8، نفلتر الناتج اللي قيمتها المطلقة أقل من 8، ونطلع آخر عنصر (-1 لو فاضية)
# apl-source:2
# filter sqgt, map modk, filter result abslt, reduce last
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/51932-list2-sqgt-modk-abslt-last.apl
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
    if x * x > 8:
      # apl-source:22
      y = x % 8
      # apl-source:23
      if abs(y) < 8:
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
تأكد_يساوي(ف([-4, -7]), 1, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([30, -9, 7, -2]), 7, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([9, 11, 22, 8, 9, 4, -2]), 4, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([19, 15, 25, 9, 3, -3, 29, 11]), 3, "حالة 5")
# apl-source:33
