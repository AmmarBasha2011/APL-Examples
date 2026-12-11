
# apl-source:1
# مثال 2075 — تجميع بـ setdefault
# apl-source:2
# Group with setdefault
# apl-source:3
# Demonstrates: setdefault، تجميع، قاموس قوايم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2075-setdefault-grouping.apl
# apl-source:6

# apl-source:7
# setdefault بترجع القيمة الموجودة، ولو المفتاح مش موجود بتحطه هو الأول.
# apl-source:8
# ده بيوفر سطر الفحص قبل الإضافة.
# apl-source:9

# apl-source:10
سجلات = [("قاهرة", "سارة"), ("جيزة", "علي"), ("قاهرة", "بدر")]
# apl-source:11

# apl-source:12
حسب_المدينة = {}
# apl-source:13
for مدينة, اسم in سجلات:
    # apl-source:14
    حسب_المدينة.setdefault(مدينة, []).append(اسم)
# apl-source:15
print(حسب_المدينة)
# apl-source:16

# apl-source:17
# نفس الفكرة لعدّ
# apl-source:18
أصوات = {}
# apl-source:19
for اسم in ["سارة", "علي", "سارة"]:
    # apl-source:20
    أصوات[اسم] = أصوات.setdefault(اسم, 0) + 1
# apl-source:21
print(أصوات)
# apl-source:22

# apl-source:23
# مجموعة بدل قائمة: منع التكرار
# apl-source:24
فريد = {}
# apl-source:25
for مدينة, اسم in سجلات:
    # apl-source:26
    فريد.setdefault(مدينة, set()).add(اسم)
# apl-source:27
print({م: sorted(ق) for م, ق in فريد.items()})
# apl-source:28

# apl-source:29
# الفرق: setdefault بتحط المفتاح حتى لو مش هتستخدمه
# apl-source:30
م = {}
# apl-source:31
م.setdefault("غير_مستخدم", [])
# apl-source:32
print(م)
# apl-source:33
