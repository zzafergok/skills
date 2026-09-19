#!/usr/bin/env ruby

require "date"
require "pathname"
require "yaml"

ROOT = Pathname(ARGV[0] || File.expand_path("..", __dir__)).realpath
ALLOWED_KEYS = %w[name description license allowed-tools metadata].freeze
NAME_PATTERN = /\A[a-z0-9]+(?:-[a-z0-9]+)*\z/

errors = []
warnings = []
names = Hash.new { |hash, key| hash[key] = [] }
files = Dir.glob(ROOT.join("**/SKILL.md")).sort

files.each do |path_string|
  path = Pathname(path_string)
  relative = path.relative_path_from(ROOT).to_s
  content = path.read

  match = content.match(/\A---\n(.*?)\n---(?:\n|\z)/m)
  unless match
    errors << "#{relative}: missing or malformed YAML frontmatter"
    next
  end

  begin
    frontmatter = YAML.safe_load(match[1], permitted_classes: [Date], aliases: false)
  rescue Psych::SyntaxError => e
    errors << "#{relative}: invalid YAML (#{e.problem})"
    next
  end

  unless frontmatter.is_a?(Hash)
    errors << "#{relative}: frontmatter must be a mapping"
    next
  end

  unexpected = frontmatter.keys - ALLOWED_KEYS
  errors << "#{relative}: unsupported frontmatter keys: #{unexpected.join(', ')}" unless unexpected.empty?

  name = frontmatter["name"]
  description = frontmatter["description"]

  unless name.is_a?(String) && NAME_PATTERN.match?(name) && name.length <= 64
    errors << "#{relative}: name must be kebab-case and no longer than 64 characters"
  end

  if name.is_a?(String)
    names[name] << relative
    folder = path.dirname.basename.to_s
    errors << "#{relative}: name '#{name}' does not match folder '#{folder}'" unless name == folder
  end

  unless description.is_a?(String) && !description.strip.empty?
    errors << "#{relative}: description must be a non-empty string"
  else
    errors << "#{relative}: description exceeds 1024 characters" if description.length > 1024
    errors << "#{relative}: description cannot contain angle brackets" if description.include?("<") || description.include?(">")
    warnings << "#{relative}: description does not explain when to use the skill" unless description.match?(/\b(use|when|for)\b/i)
  end

  errors << "#{relative}: unfinished TODO placeholder" if content.match?(/^\s*\[TODO:[^\]]*\]\s*$/)

  line_count = content.lines.count
  warnings << "#{relative}: #{line_count} lines; consider progressive disclosure" if line_count > 500

  content.scan(/\[[^\]]*\]\(([^)]+)\)/).flatten.each do |target|
    next if target.match?(/\A(?:https?:|mailto:|#)/)

    clean_target = target.split("#", 2).first
    next if clean_target.nil? || clean_target.empty?

    resolved = path.dirname.join(clean_target).cleanpath
    errors << "#{relative}: broken local link #{target}" unless resolved.exist?
  end
end

names.each do |name, paths|
  errors << "duplicate skill name '#{name}': #{paths.join(', ')}" if paths.length > 1
end

puts "Validated #{files.length} skills"
warnings.each { |warning| puts "WARN  #{warning}" }
errors.each { |error| puts "ERROR #{error}" }
puts "#{errors.length} error(s), #{warnings.length} warning(s)"

exit(errors.empty? ? 0 : 1)
