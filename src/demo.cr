# Command-line demo for ARA 4125 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4125"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4125.summary(lang)
puts Ara4125.privacy_note(lang)
puts
puts "== Ideas =="
Ara4125::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4125.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4125.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4125.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4125::Task.new("venue", true), Ara4125::Task.new("cake")]
guests = [Ara4125::Guest.new("Ana", 1, true), Ara4125::Guest.new("Bob", 1)]
moments = [Ara4125::Moment.new("19:00", "arrival"), Ara4125::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4125.tasks_done(tasks)}/#{tasks.size} (#{Ara4125.progress(Ara4125.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4125.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4125.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4125.budget_share(195.5, guests.size)}"
puts Ara4125.retrospective(moments, lang)
puts Ara4125.welcome("Allyson", lang)
