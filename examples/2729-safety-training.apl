# مثال 2729 — صلاحية تدريب السلامة
# Safety training expiry
# Demonstrates: تدريب، مواعيد، التزام
#
# Run:  python apl.py examples/2729-safety-training.apl

# التدريب صالح سنتين، والموظف مايشتغلش في الموقع من غيره.

import datetime

موظفين = [("سارة", datetime.date(2026, 3, 1)), ("عمر", datetime.date(2024, 5, 1))]

اليوم = datetime.date(2026, 12, 11)
لكل م في موظفين:
    فرق = (اليوم - م[1]).days
    لو فرق > 730:
        اطبع(م[0], "تدريبه منتهي — ممنوع يشتغل")
    وإلا:
        اطبع(م[0], "سليم")
