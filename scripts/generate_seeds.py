"""Generate synthetic seed CSVs for a fibre-internet / mobile subscription business (all data simulated)."""
import csv, random
from datetime import date, timedelta
from pathlib import Path

random.seed(11)
OUT = Path(__file__).resolve().parents[1] / "seeds"
PLANS = [("P100", "Fibre 100", "internet", 55.0), ("P500", "Fibre 500", "internet", 75.0),
         ("P1G", "Fibre 1 Gig", "internet", 95.0), ("M5", "Mobile 5GB", "mobile", 25.0),
         ("M20", "Mobile 20GB", "mobile", 40.0)]
REGIONS = ["Toronto", "Ottawa", "Halifax", "Calgary", "Vancouver"]
start = date(2025, 1, 1)

customers, subs, invoices, tickets = [], [], [], []
sid = tid = iid = 0
for c in range(1, 1201):
    signup = start + timedelta(days=random.randint(0, 600))
    region = random.choice(REGIONS)
    customers.append([c, f"cust{c:05d}@example.com", region, signup.isoformat(),
                      random.choice(["web", "referral", "door_to_door", "partner"])])
    for _ in range(random.choice([1, 1, 1, 2])):
        sid += 1
        plan = random.choice(PLANS)
        s_start = signup + timedelta(days=random.randint(0, 30))
        churned = random.random() < 0.28
        s_end = s_start + timedelta(days=random.randint(60, 500)) if churned else None
        subs.append([sid, c, plan[0], s_start.isoformat(), s_end.isoformat() if s_end else "",
                     "cancelled" if churned else "active"])
        d = s_start
        last = min(s_end or date(2026, 11, 30), date(2026, 11, 30))
        while d <= last:
            iid += 1
            disc = 10.0 if random.random() < 0.1 else 0.0
            invoices.append([iid, sid, d.isoformat(), plan[3], disc,
                             random.choices(["paid", "paid", "paid", "late", "failed"])[0]])
            d = (d.replace(day=1) + timedelta(days=32)).replace(day=min(d.day, 28))
        for _ in range(random.randint(0, 3)):
            tid += 1
            opened = s_start + timedelta(days=random.randint(0, 120))
            tickets.append([tid, c, opened.isoformat(),
                            random.choice(["billing", "outage", "speed", "install", "device"]),
                            round(random.lognormvariate(1.5, 0.8), 1)])

def write(name, header, rows):
    with open(OUT / f"{name}.csv", "w", newline="") as f:
        w = csv.writer(f); w.writerow(header); w.writerows(rows)

write("raw_plans", ["plan_id", "plan_name", "product_line", "list_price"], PLANS)
write("raw_customers", ["customer_id", "email", "region", "signup_date", "acquisition_channel"], customers)
write("raw_subscriptions", ["subscription_id", "customer_id", "plan_id", "start_date", "end_date", "status"], subs)
write("raw_invoices", ["invoice_id", "subscription_id", "invoice_date", "amount", "discount", "payment_status"], invoices)
write("raw_support_tickets", ["ticket_id", "customer_id", "opened_date", "category", "hours_to_resolve"], tickets)
print(len(customers), len(subs), len(invoices), len(tickets))
