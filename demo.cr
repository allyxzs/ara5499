# Command-line demo for ARA 5499 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5499"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5499.summary(lang)
puts Ara5499.privacy_note(lang)
puts
puts "== Ideas =="
Ara5499::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5499.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5499.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5499.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5499::Task.new("venue", true), Ara5499::Task.new("cake")]
guests = [Ara5499::Guest.new("Ana", 1, true), Ara5499::Guest.new("Bob", 1)]
moments = [Ara5499::Moment.new("19:00", "arrival"), Ara5499::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5499.tasks_done(tasks)}/#{tasks.size} (#{Ara5499.progress(Ara5499.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5499.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5499.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5499.budget_share(195.5, guests.size)}"
puts Ara5499.retrospective(moments, lang)
puts Ara5499.welcome("Allyson", lang)
