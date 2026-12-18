#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="335"
SKILL_SLUG="reb-construction-epc-subcontract"
REPO_URL="https://github.com/vbc-official/reb-construction-epc-subcontract.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Loại hợp đồng và hình thức giá" "EPC/Turnkey, Thi công (Build) hay Thầu phụ; giá trọn gói (Lump Sum), theo đơn giá cố định hay đơn giá điều chỉnh."
  printf '  - %s: %s\n' "Phạm vi công việc và ranh giới giao diện" "Bảng phân chia trách nhiệm (Responsibility Matrix) giữa Chủ đầu tư - Tổng thầu - Thầu phụ, đặc biệt là phần vật tư cấp A (nếu có)."
  printf '  - %s: %s\n' "Tiến độ tổng thể và các mốc phạt" "Ngày khởi công, các mốc tiến độ trung gian (Milestones), ngày hoàn thành bàn giao và mức phạt chậm tiến độ."
  printf '  - %s: %s\n' "Điều kiện tạm ứng, thanh toán và bảo lãnh" "Tỷ lệ tạm ứng, điều kiện giải ngân theo mốc/hàng tháng, tỷ lệ giữ lại bảo hành (Retention) và các loại bảo lãnh ngân hàng."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Dự thảo Hợp đồng EPC / Hợp đồng thi công / Hợp đồng thầu phụ hoàn chỉnh."
  printf '%s\n' "2. [ ] Ma trận phân chia trách nhiệm (Responsibility & Interface Matrix) và thứ tự ưu tiên tài liệu."
  printf '%s\n' "3. [ ] Bộ mẫu phụ lục Bảo lãnh tạm ứng, Bảo lãnh thực hiện hợp đồng và Bảo lãnh bảo hành."
  printf '%s\n' "4. [ ] Checklist rà soát các điều khoản rủi ro về thanh toán, phạt tiến độ và phát sinh."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
