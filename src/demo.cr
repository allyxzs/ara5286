# Command-line demo for ARA 5286 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5286"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5286.summary(lang)
puts Ara5286.privacy_note(lang)
puts
puts "== Ideas =="
Ara5286::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5286.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5286.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5286.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5286::Task.new("venue", true), Ara5286::Task.new("cake")]
guests = [Ara5286::Guest.new("Ana", 1, true), Ara5286::Guest.new("Bob", 1)]
moments = [Ara5286::Moment.new("19:00", "arrival"), Ara5286::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5286.tasks_done(tasks)}/#{tasks.size} (#{Ara5286.progress(Ara5286.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5286.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5286.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5286.budget_share(195.5, guests.size)}"
puts Ara5286.retrospective(moments, lang)
puts Ara5286.welcome("Allyson", lang)
