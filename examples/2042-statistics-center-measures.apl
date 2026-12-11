# مثال 2042 — متوسط ووسيط ومنوال
# Mean, median and mode
# Demonstrates: statistics، مركز البيانات، فرق المتوسط والوسيط
#
# Run:  python apl.py examples/2042-statistics-center-measures.apl

# المتوسط بيتأثر بالقيم الشاذة، والوسيط لأ.
# المنوال هو القيمة الأكثر تكراراً.

استورد statistics

درجات = [70, 80, 90, 60, 100]
اطبع(statistics.mean(درجات))
اطبع(statistics.median(درجات))

# قائمة فيها قيمة شاذة واحدة
مع_شاذة = درجات + [1000]
اطبع(statistics.mean(مع_شاذة))
اطبع(statistics.median(مع_شاذة))

# الوسيط لقائمة زوجية = متوسط الوسطين
اطبع(statistics.median([1, 2, 3, 4]))

# المنوال
اطبع(statistics.mode([1, 2, 2, 3]))

# المتوسط من غير statistics
اطبع(sum(درجات) / طول(درجات))
