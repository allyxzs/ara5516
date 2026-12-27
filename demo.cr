# Command-line demo for ARA 5516 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5516"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5516.summary(lang)
puts Ara5516.privacy_note(lang)
puts
puts "== Ideas =="
Ara5516::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5516.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5516.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5516.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5516::Task.new("venue", true), Ara5516::Task.new("cake")]
guests = [Ara5516::Guest.new("Ana", 1, true), Ara5516::Guest.new("Bob", 1)]
moments = [Ara5516::Moment.new("19:00", "arrival"), Ara5516::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5516.tasks_done(tasks)}/#{tasks.size} (#{Ara5516.progress(Ara5516.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5516.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5516.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5516.budget_share(195.5, guests.size)}"
puts Ara5516.retrospective(moments, lang)
puts Ara5516.welcome("Allyson", lang)
