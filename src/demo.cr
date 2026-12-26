# Command-line demo for ARA 4356 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4356"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4356.summary(lang)
puts Ara4356.privacy_note(lang)
puts
puts "== Ideas =="
Ara4356::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4356.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4356.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4356.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4356::Task.new("venue", true), Ara4356::Task.new("cake")]
guests = [Ara4356::Guest.new("Ana", 1, true), Ara4356::Guest.new("Bob", 1)]
moments = [Ara4356::Moment.new("19:00", "arrival"), Ara4356::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4356.tasks_done(tasks)}/#{tasks.size} (#{Ara4356.progress(Ara4356.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4356.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4356.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4356.budget_share(195.5, guests.size)}"
puts Ara4356.retrospective(moments, lang)
puts Ara4356.welcome("Allyson", lang)
