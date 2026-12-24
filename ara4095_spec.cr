require "spec"
require "../src/ara4095"

describe Ara4095 do
  it "identifies itself in three languages" do
    Ara4095.summary("en").should contain("ARA 4095")
    Ara4095.summary("pt").should contain("ARA 4095")
    Ara4095.summary("es").should contain("ARA 4095")
  end

  it "has celebration ideas in EN, PT and ES" do
    Ara4095::IDEAS.size.should eq(4)
    Ara4095::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara4095.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara4095::Task.new("a", true), Ara4095::Task.new("b")]
    Ara4095.tasks_done(tasks).should eq(1)
    guests = [Ara4095::Guest.new("Ana", 1, true), Ara4095::Guest.new("Bob", 2)]
    Ara4095.confirmed_count(guests).should eq(1)
    Ara4095.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara4095.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara4095::Moment.new("20:00", "toast"), Ara4095::Moment.new("19:00", "arrival")]
    Ara4095.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara4095.search_ideas("", "en").size.should eq(4)
    Ara4095.privacy_note("en").should contain("device")
    Ara4095.privacy_note("pt").should contain("aparelho")
    Ara4095.privacy_note("es").should contain("dispositivo")
  end
end
