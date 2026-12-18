<#
.SYNOPSIS
PowerShell runner for standalone skill repository reb-construction-epc-subcontract.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/reb-construction-epc-subcontract'
)

$ErrorActionPreference = 'Stop'
$SkillId = '335'
$SkillSlug = 'reb-construction-epc-subcontract'
$RepoUrl = 'https://github.com/vbc-official/reb-construction-epc-subcontract.git'

$RequiredInputs = @(
    @{ Field = 'Loại hợp đồng và hình thức giá'; Detail = 'EPC/Turnkey, Thi công (Build) hay Thầu phụ; giá trọn gói (Lump Sum), theo đơn giá cố định hay đơn giá điều chỉnh.' },
    @{ Field = 'Phạm vi công việc và ranh giới giao diện'; Detail = 'Bảng phân chia trách nhiệm (Responsibility Matrix) giữa Chủ đầu tư - Tổng thầu - Thầu phụ, đặc biệt là phần vật tư cấp A (nếu có).' },
    @{ Field = 'Tiến độ tổng thể và các mốc phạt'; Detail = 'Ngày khởi công, các mốc tiến độ trung gian (Milestones), ngày hoàn thành bàn giao và mức phạt chậm tiến độ.' },
    @{ Field = 'Điều kiện tạm ứng, thanh toán và bảo lãnh'; Detail = 'Tỷ lệ tạm ứng, điều kiện giải ngân theo mốc/hàng tháng, tỷ lệ giữ lại bảo hành (Retention) và các loại bảo lãnh ngân hàng.' }
)
$Checklist = @(
    'Dự thảo Hợp đồng EPC / Hợp đồng thi công / Hợp đồng thầu phụ hoàn chỉnh.',
    'Ma trận phân chia trách nhiệm (Responsibility & Interface Matrix) và thứ tự ưu tiên tài liệu.',
    'Bộ mẫu phụ lục Bảo lãnh tạm ứng, Bảo lãnh thực hiện hợp đồng và Bảo lãnh bảo hành.',
    'Checklist rà soát các điều khoản rủi ro về thanh toán, phạt tiến độ và phát sinh.'
)

$WorkflowSteps = @(
    @{ Step = 'Xác định hình thức hợp đồng và thứ tự ưu tiên tài liệu'; Actions = @('Lựa chọn loại giá hợp đồng phù hợp (Trọn gói khi thiết kế đã rõ 100%; Đơn giá cố định khi khối lượng có thể biến động).', 'Quy định rõ thứ tự ưu tiên áp dụng khi có mâu thuẫn giữa các tài liệu: Hợp đồng -> Điều kiện cụ thể -> Điều kiện chung -> Chỉ dẫn kỹ thuật -> Bản vẽ -> BOQ.') },
    @{ Step = 'Thiết lập phạm vi công việc và ma trận ranh giới (Interface Matrix)'; Actions = @('Liệt kê chi tiết các hạng mục bao gồm và không bao gồm (Exclusions) trong giá hợp đồng.', 'Với hợp đồng EPC: quy định rõ trách nhiệm của Tổng thầu đối với sai sót thiết kế, cấp phép kết nối hạ tầng và chạy thử nghiệm thu hiệu năng (Performance Test).') },
    @{ Step = 'Soạn điều khoản tạm ứng, thanh toán và bảo lãnh ngân hàng'; Actions = @('Quy định điều kiện tiên quyết để nhận tạm ứng (phải nộp Bảo lãnh tạm ứng và Bảo lãnh thực hiện hợp đồng vô điều kiện, không hủy ngang).', 'Đối với hợp đồng thầu phụ: cân nhắc điều khoản thanh toán theo giai đoạn nghiệm thu và kiểm soát rủi ro điều khoản Pay-when-paid theo quy định pháp luật.') },
    @{ Step = 'Quy định chặt chẽ về phát sinh (VO), phạt vi phạm và bất khả kháng'; Actions = @('Yêu cầu mọi phát sinh thay đổi thiết kế hoặc khối lượng phải có Chỉ thị thay đổi (Variation Instruction) bằng văn bản trước khi thi công.', 'Đặt mức phạt chậm tiến độ (Liquidated Damages) theo %/ngày hoặc %/tuần và mức trần phạt tối đa (thường 8%-12% giá trị hợp đồng tùy nguồn vốn).') },
    @{ Step = 'Thiết kế điều khoản bàn giao, bảo hành và chấm dứt hợp đồng'; Actions = @('Quy định điều kiện cấp Biên bản nghiệm thu bàn giao (TOC) và Biên bản hết thời hạn bảo hành (DLP).', 'Làm rõ quyền tạm ngừng hoặc chấm dứt hợp đồng khi một bên vi phạm nghiêm trọng, kèm cơ chế thu giữ vật tư/thiết bị và thanh quyết toán phần việc đã làm.') }
)
$Rules = @(
    'Giới hạn phạt vi phạm hợp đồng xây dựng sử dụng vốn nhà nước: Không quá 12% giá trị phần hợp đồng bị vi phạm (theo Luật Xây dựng).',
    'Mức bảo đảm thực hiện hợp đồng thông thường: 2% - 10% giá trị hợp đồng (với dự án vốn nhà nước theo Nghị định 37/2015/NĐ-CP và Luật Đấu thầu).',
    'Mức tiền giữ lại bảo hành (Retention Money) phổ biến: 5% giá trị quyết toán (hoặc thay thế bằng Bảo lãnh bảo hành ngân hàng có giá trị tương đương).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Soạn thảo Hợp đồng tổng thầu EPC và hợp đồng thầu phụ thi công'
            Category = 'Bất động sản, Xây dựng & Đấu thầu'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
