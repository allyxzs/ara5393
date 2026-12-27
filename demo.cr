# Command-line demo for ARA 5393 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5393"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5393.summary(lang)
puts Ara5393.privacy_note(lang)
puts
puts "== Ideas =="
Ara5393::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5393.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5393.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5393.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5393::Task.new("venue", true), Ara5393::Task.new("cake")]
guests = [Ara5393::Guest.new("Ana", 1, true), Ara5393::Guest.new("Bob", 1)]
moments = [Ara5393::Moment.new("19:00", "arrival"), Ara5393::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5393.tasks_done(tasks)}/#{tasks.size} (#{Ara5393.progress(Ara5393.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5393.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5393.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5393.budget_share(195.5, guests.size)}"
puts Ara5393.retrospective(moments, lang)
puts Ara5393.welcome("Allyson", lang)
