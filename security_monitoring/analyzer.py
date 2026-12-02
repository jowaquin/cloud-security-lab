import csv

with open("auth.csv", newline="") as f:
    events = list(csv.DictReader(f))

tp = fp = fn = tn = 0
with open("alerts.csv", "w", newline="") as f:
    writer = csv.writer(f)
    writer.writerow(["time", "user", "rule", "severity"])
    for e in events:
        if e["result"] not in ("failed", "success"):
            raise ValueError("Invalid result")
        if e["actual"] not in ("0", "1"):
            raise ValueError("Invalid label")
        actual = int(e["actual"])
        pred = int(e["result"] == "failed")
        if pred:
            writer.writerow([e["time"], e["user"], "AUTH-01", "medium"])
        tp += int(pred == 1 and actual == 1)
        fp += int(pred == 1 and actual == 0)
        fn += int(pred == 0 and actual == 1)
        tn += int(pred == 0 and actual == 0)

precision = tp / (tp + fp) if tp + fp else 0
recall = tp / (tp + fn) if tp + fn else 0
f1 = 2 * precision * recall / (precision + recall) if precision + recall else 0
print("TP, FP, FN, TN:", tp, fp, fn, tn)
print(f"Precision={precision:.2%}")
print(f"Recall={recall:.2%}; F1={f1:.2%}")
