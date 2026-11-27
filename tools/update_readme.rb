#!/usr/bin/env ruby

require "date"
require "pathname"
require "yaml"

ROOT = Pathname(File.expand_path("..", __dir__)).realpath

skills = Dir.glob(ROOT.join("**/SKILL.md")).sort.map do |path_string|
  path = Pathname(path_string)
  content = path.read
  frontmatter = YAML.safe_load(
    content.match(/\A---\n(.*?)\n---(?:\n|\z)/m)[1],
    permitted_classes: [Date],
    aliases: false
  )

  {
    category: path.dirname.parent.basename.to_s,
    folder: path.dirname.basename.to_s,
    description: frontmatter.fetch("description").gsub(/\s+/, " ").strip
  }
end

lines = [
  "# AI Skill Hub",
  "",
  "Bu depo, farklı projelerde seçilerek kullanılabilen proje-bağımsız Codex skill'lerini içerir. Kütüphane kaynak havuzu olarak tutulur; bir projede yalnızca gerçekten gerekli skill'lerin etkinleştirilmesi önerilir.",
  "",
  "## Kullanım",
  "",
  "Codex bir repoda `<repo>/.agents/skills/` altındaki skill'leri otomatik keşfeder. İhtiyaç duyulan skill klasörünü bu konuma kopyalayabilir veya sembolik bağlantı verebilirsin:",
  "",
  "```bash",
  "mkdir -p .agents/skills",
  "ln -s <path-to-skills-repo>/08-engineering-quality/playwright-skill .agents/skills/playwright-skill",
  "```",
  "",
  "Tüm koleksiyonu aynı anda etkinleştirmek yerine görevle ilgili küçük bir seçim kullan. Takım tarafından paylaşılacak proje skill'lerini repoya ekle; kişisel ve projeler arası skill'ler için kullanıcı kapsamını tercih et.",
  "",
  "## Kalite Kontrolü",
  "",
  "```bash",
  "ruby tools/validate_skills.rb",
  "ruby tools/update_readme.rb",
  "```",
  "",
  "Doğrulayıcı YAML frontmatter, ad-klasör eşleşmesi, yinelenen adlar, açıklama sınırları ve kırık yerel bağlantıları kontrol eder. Uzun skill'ler için aşamalı bilgi yükleme uyarısı verir.",
  "",
  "## Birleştirilen Eski Adlar",
  "",
  "| Eski ad | Güncel karşılık |",
  "| --- | --- |",
  "| `ai-assisted-development` | `pair-programming` veya `code-review-excellence` |",
  "| `ai-chatbot-engineer` | `backend-ai-architect` |",
  "| `applying-brand-guidelines` | `brand-guidelines` |",
  "| `architecture`, `system-design`, `engineering-architect`, `software-architecture`, `senior-architect` | `senior-software-architect` |",
  "| `c4-architecture`, `c4-mobile` | `technical-diagram-expert` |",
  "| `mobile-app-financial-planning` | `startup-financial-modeling` |",
  "| `prompt-caching`, `prompt-optimize` | `prompt-engineering-patterns` |",
  "| `flutter-development` | `mobile-flutter-dev` |",
  "| `ui-ux-pro-max`, `premium-ui-ux-designer` | `ui-ux-designer` |",
  "| `design-research` | `ux-researcher-designer` |",
  "| `product-strategy-lead` | `product-strategist` |",
  "| `project-management-pmbok` | `pmbok-project-management` |",
  "| `branding-domain-generator` | `domain-name-brainstormer` |",
  "| `code-reviewer-skill` | `code-review-excellence` |",
  "| `create-plan`, `execution-planner`, `implementation-plan-generator`, `writing-plans` | `project-planner-skill` |",
  "",
  "## Skill Kataloğu",
  "",
  "Toplam #{skills.length} skill bulunmaktadır.",
  ""
]

skills.group_by { |skill| skill[:category] }.each do |category, category_skills|
  lines << "### #{category}"
  lines << ""
  lines << "| Skill | Açıklama |"
  lines << "| --- | --- |"
  category_skills.each do |skill|
    description = skill[:description].gsub("|", "\\|")
    lines << "| `#{skill[:folder]}` | #{description} |"
  end
  lines << ""
end

ROOT.join("README.md").write(lines.join("\n").rstrip + "\n")
puts "Updated README.md with #{skills.length} skills"
