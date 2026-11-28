
# apl-source:1
# مثال 9939 — تحويل وحدة إلى 22 وحدات صغرى والعكس
# apl-source:2
# Convert units with factor 22
# apl-source:3
# Demonstrates: تحويلات ومقادير
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/9939-unit-scale-22.apl
# apl-source:6

# apl-source:7
# نضرب للتحويل للوحدة الأصغر
# apl-source:8
# ونقسم مع الباقي للرجوع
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
def ف(ن):
  # apl-source:19
  return [ن * 22, ن // 22, ن % 22]
# apl-source:20

# apl-source:21
تأكد_يساوي(ف(0), [0, 0, 0], "حالة 1")
# apl-source:22
تأكد_يساوي(ف(1), [22, 0, 1], "حالة 2")
# apl-source:23
تأكد_يساوي(ف(22), [484, 1, 0], "حالة 3")
# apl-source:24
تأكد_يساوي(ف(1000), [22000, 45, 10], "حالة 4")
# apl-source:25
