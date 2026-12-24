# Command-line demo for ARA 4065 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4065"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4065.summary(lang)
puts Ara4065.privacy_note(lang)
puts
puts "== Ideas =="
Ara4065::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4065.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4065.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4065.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4065::Task.new("venue", true), Ara4065::Task.new("cake")]
guests = [Ara4065::Guest.new("Ana", 1, true), Ara4065::Guest.new("Bob", 1)]
moments = [Ara4065::Moment.new("19:00", "arrival"), Ara4065::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4065.tasks_done(tasks)}/#{tasks.size} (#{Ara4065.progress(Ara4065.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4065.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4065.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4065.budget_share(195.5, guests.size)}"
puts Ara4065.retrospective(moments, lang)
puts Ara4065.welcome("Allyson", lang)
