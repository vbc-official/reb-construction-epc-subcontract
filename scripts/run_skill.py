#!/usr/bin/env python3
"""Python runner and input validator for reb-construction-epc-subcontract."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "335",
  "slug": "reb-construction-epc-subcontract",
  "title": "Soạn thảo Hợp đồng tổng thầu EPC và hợp đồng thầu phụ thi công",
  "description": "Soạn thảo và rà soát Hợp đồng tổng thầu Thiết kế - Cung cấp thiết bị - Thi công (EPC) và Hợp đồng thầu phụ thi công xây dựng theo Nghị định 37/2015/NĐ-CP và thông lệ FIDIC nhằm kiểm soát tiến độ, chất lượng và rủi ro thanh toán.",
  "category": "Bất động sản, Xây dựng & Đấu thầu",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Loại hợp đồng và hình thức giá",
      "detail": "EPC/Turnkey, Thi công (Build) hay Thầu phụ; giá trọn gói (Lump Sum), theo đơn giá cố định hay đơn giá điều chỉnh."
    },
    {
      "field": "Phạm vi công việc và ranh giới giao diện",
      "detail": "Bảng phân chia trách nhiệm (Responsibility Matrix) giữa Chủ đầu tư - Tổng thầu - Thầu phụ, đặc biệt là phần vật tư cấp A (nếu có)."
    },
    {
      "field": "Tiến độ tổng thể và các mốc phạt",
      "detail": "Ngày khởi công, các mốc tiến độ trung gian (Milestones), ngày hoàn thành bàn giao và mức phạt chậm tiến độ."
    },
    {
      "field": "Điều kiện tạm ứng, thanh toán và bảo lãnh",
      "detail": "Tỷ lệ tạm ứng, điều kiện giải ngân theo mốc/hàng tháng, tỷ lệ giữ lại bảo hành (Retention) và các loại bảo lãnh ngân hàng."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Xác định hình thức hợp đồng và thứ tự ưu tiên tài liệu",
      "actions": [
        "Lựa chọn loại giá hợp đồng phù hợp (Trọn gói khi thiết kế đã rõ 100%; Đơn giá cố định khi khối lượng có thể biến động).",
        "Quy định rõ thứ tự ưu tiên áp dụng khi có mâu thuẫn giữa các tài liệu: Hợp đồng -> Điều kiện cụ thể -> Điều kiện chung -> Chỉ dẫn kỹ thuật -> Bản vẽ -> BOQ."
      ]
    },
    {
      "stepTitle": "Thiết lập phạm vi công việc và ma trận ranh giới (Interface Matrix)",
      "actions": [
        "Liệt kê chi tiết các hạng mục bao gồm và không bao gồm (Exclusions) trong giá hợp đồng.",
        "Với hợp đồng EPC: quy định rõ trách nhiệm của Tổng thầu đối với sai sót thiết kế, cấp phép kết nối hạ tầng và chạy thử nghiệm thu hiệu năng (Performance Test)."
      ]
    },
    {
      "stepTitle": "Soạn điều khoản tạm ứng, thanh toán và bảo lãnh ngân hàng",
      "actions": [
        "Quy định điều kiện tiên quyết để nhận tạm ứng (phải nộp Bảo lãnh tạm ứng và Bảo lãnh thực hiện hợp đồng vô điều kiện, không hủy ngang).",
        "Đối với hợp đồng thầu phụ: cân nhắc điều khoản thanh toán theo giai đoạn nghiệm thu và kiểm soát rủi ro điều khoản Pay-when-paid theo quy định pháp luật."
      ]
    },
    {
      "stepTitle": "Quy định chặt chẽ về phát sinh (VO), phạt vi phạm và bất khả kháng",
      "actions": [
        "Yêu cầu mọi phát sinh thay đổi thiết kế hoặc khối lượng phải có Chỉ thị thay đổi (Variation Instruction) bằng văn bản trước khi thi công.",
        "Đặt mức phạt chậm tiến độ (Liquidated Damages) theo %/ngày hoặc %/tuần và mức trần phạt tối đa (thường 8%-12% giá trị hợp đồng tùy nguồn vốn)."
      ]
    },
    {
      "stepTitle": "Thiết kế điều khoản bàn giao, bảo hành và chấm dứt hợp đồng",
      "actions": [
        "Quy định điều kiện cấp Biên bản nghiệm thu bàn giao (TOC) và Biên bản hết thời hạn bảo hành (DLP).",
        "Làm rõ quyền tạm ngừng hoặc chấm dứt hợp đồng khi một bên vi phạm nghiêm trọng, kèm cơ chế thu giữ vật tư/thiết bị và thanh quyết toán phần việc đã làm."
      ]
    }
  ],
  "rules": [
    "Giới hạn phạt vi phạm hợp đồng xây dựng sử dụng vốn nhà nước: Không quá 12% giá trị phần hợp đồng bị vi phạm (theo Luật Xây dựng).",
    "Mức bảo đảm thực hiện hợp đồng thông thường: 2% - 10% giá trị hợp đồng (với dự án vốn nhà nước theo Nghị định 37/2015/NĐ-CP và Luật Đấu thầu).",
    "Mức tiền giữ lại bảo hành (Retention Money) phổ biến: 5% giá trị quyết toán (hoặc thay thế bằng Bảo lãnh bảo hành ngân hàng có giá trị tương đương)."
  ],
  "pitfalls": [
    "Không quy định thứ tự ưu tiên tài liệu hợp đồng, dẫn đến tranh cãi khi bản vẽ chi tiết khác với bảng tiên lượng BOQ.",
    "Thiếu điều khoản thu hồi tiền tạm ứng dần qua từng đợt thanh toán (Advance Payment Recovery), khiến tổng thầu/thầu phụ nhận nhiều tiền hơn khối lượng thực tế.",
    "Ký hợp đồng EPC trọn gói nhưng chủ đầu tư vẫn can thiệp sâu vào chỉ định nhà cung cấp, làm mờ ranh giới trách nhiệm bảo hành và tiến độ."
  ],
  "checklist": [
    "Dự thảo Hợp đồng EPC / Hợp đồng thi công / Hợp đồng thầu phụ hoàn chỉnh.",
    "Ma trận phân chia trách nhiệm (Responsibility & Interface Matrix) và thứ tự ưu tiên tài liệu.",
    "Bộ mẫu phụ lục Bảo lãnh tạm ứng, Bảo lãnh thực hiện hợp đồng và Bảo lãnh bảo hành.",
    "Checklist rà soát các điều khoản rủi ro về thanh toán, phạt tiến độ và phát sinh."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
