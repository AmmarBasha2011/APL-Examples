
# apl-source:1
# مثال 2028 — قاموس افتراضي للتجميع
# apl-source:2
# defaultdict for grouping
# apl-source:3
# Demonstrates: defaultdict، تجميع، قوائم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2028-defaultdict-grouping.apl
# apl-source:6

# apl-source:7
# defaultdict بيولّد قيمة أولى تلقائي، فمش محتاج تفحص المفتاح قبل الإضافة.
# apl-source:8

# apl-source:9
from collections import defaultdict
# apl-source:10

# apl-source:11
# تجميع كلمات على أول حرف
# apl-source:12
كلمات = ["كتاب", "قلم", "كرسي", "قصة", "ورق"]
# apl-source:13
حسب_الحرف = defaultdict(list)
# apl-source:14
for ك in كلمات:
    # apl-source:15
    حسب_الحرف[ك[0]].append(ك)
# apl-source:16
print(dict(حسب_الحرف))
# apl-source:17

# apl-source:18
# عدّاد بالافتراضي صفر، من غير .get
# apl-source:19
أصوات = defaultdict(int)
# apl-source:20
for اسم in ["سارة", "علي", "سارة"]:
    # apl-source:21
    أصوات[اسم] += 1
# apl-source:22
print(dict(أصوات))
# apl-source:23

# apl-source:24
# مجموع لكل مفتاح
# apl-source:25
مبيعات = defaultdict(int)
# apl-source:26
for صنف, كمية in [("كتاب", 2), ("قلم", 5), ("كتاب", 3)]:
    # apl-source:27
    مبيعات[صنف] += كمية
# apl-source:28
print(dict(مبيعات))
# apl-source:29

# apl-source:30
# المفتاح الغريب بيتولّد وقت القراءة، فخد بالك
# apl-source:31
print(أصوات["محدش"], len(أصوات))
# apl-source:32
