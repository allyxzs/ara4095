# Command-line demo for ARA 4095 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4095"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4095.summary(lang)
puts Ara4095.privacy_note(lang)
puts
puts "== Ideas =="
Ara4095::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4095.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4095.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4095.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4095::Task.new("venue", true), Ara4095::Task.new("cake")]
guests = [Ara4095::Guest.new("Ana", 1, true), Ara4095::Guest.new("Bob", 1)]
moments = [Ara4095::Moment.new("19:00", "arrival"), Ara4095::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4095.tasks_done(tasks)}/#{tasks.size} (#{Ara4095.progress(Ara4095.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4095.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4095.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4095.budget_share(195.5, guests.size)}"
puts Ara4095.retrospective(moments, lang)
puts Ara4095.welcome("Allyson", lang)
