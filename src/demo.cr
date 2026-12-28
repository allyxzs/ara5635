# Command-line demo for ARA 5635 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5635"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5635.summary(lang)
puts Ara5635.privacy_note(lang)
puts
puts "== Ideas =="
Ara5635::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5635.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5635.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5635.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5635::Task.new("venue", true), Ara5635::Task.new("cake")]
guests = [Ara5635::Guest.new("Ana", 1, true), Ara5635::Guest.new("Bob", 1)]
moments = [Ara5635::Moment.new("19:00", "arrival"), Ara5635::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5635.tasks_done(tasks)}/#{tasks.size} (#{Ara5635.progress(Ara5635.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5635.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5635.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5635.budget_share(195.5, guests.size)}"
puts Ara5635.retrospective(moments, lang)
puts Ara5635.welcome("Allyson", lang)
