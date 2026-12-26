# Command-line demo for ARA 4447 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4447"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4447.summary(lang)
puts Ara4447.privacy_note(lang)
puts
puts "== Ideas =="
Ara4447::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4447.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4447.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4447.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4447::Task.new("venue", true), Ara4447::Task.new("cake")]
guests = [Ara4447::Guest.new("Ana", 1, true), Ara4447::Guest.new("Bob", 1)]
moments = [Ara4447::Moment.new("19:00", "arrival"), Ara4447::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4447.tasks_done(tasks)}/#{tasks.size} (#{Ara4447.progress(Ara4447.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4447.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4447.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4447.budget_share(195.5, guests.size)}"
puts Ara4447.retrospective(moments, lang)
puts Ara4447.welcome("Allyson", lang)
