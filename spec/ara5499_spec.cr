require "spec"
require "../src/ara5499"

describe Ara5499 do
  it "identifies itself in three languages" do
    Ara5499.summary("en").should contain("ARA 5499")
    Ara5499.summary("pt").should contain("ARA 5499")
    Ara5499.summary("es").should contain("ARA 5499")
  end

  it "has ideas in EN, PT and ES" do
    Ara5499::IDEAS.size.should eq(4)
    Ara5499::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5499.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5499::Task.new("a", true), Ara5499::Task.new("b")]
    Ara5499.tasks_done(tasks).should eq(1)
    guests = [Ara5499::Guest.new("Ana", 1, true), Ara5499::Guest.new("Bob", 2)]
    Ara5499.confirmed_count(guests).should eq(1)
    Ara5499.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5499.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5499::Moment.new("20:00", "toast"), Ara5499::Moment.new("19:00", "arrival")]
    Ara5499.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5499.search_ideas("", "en").size.should eq(4)
    Ara5499.privacy_note("en").should contain("device")
    Ara5499.privacy_note("pt").should contain("aparelho")
    Ara5499.privacy_note("es").should contain("dispositivo")
  end
end
