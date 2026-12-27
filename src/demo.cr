# Command-line demo for ARA 5204 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5204"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5204.summary(lang)
puts Ara5204.privacy_note(lang)
puts
puts "== Ideas =="
Ara5204::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5204.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5204.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5204.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5204::Task.new("venue", true), Ara5204::Task.new("cake")]
guests = [Ara5204::Guest.new("Ana", 1, true), Ara5204::Guest.new("Bob", 1)]
moments = [Ara5204::Moment.new("19:00", "arrival"), Ara5204::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5204.tasks_done(tasks)}/#{tasks.size} (#{Ara5204.progress(Ara5204.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5204.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5204.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5204.budget_share(195.5, guests.size)}"
puts Ara5204.retrospective(moments, lang)
puts Ara5204.welcome("Allyson", lang)
