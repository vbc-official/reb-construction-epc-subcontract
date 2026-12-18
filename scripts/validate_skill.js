#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
