require "spec"
require "../src/ara5204"

describe Ara5204 do
  it "identifies itself in three languages" do
    Ara5204.summary("en").should contain("ARA 5204")
    Ara5204.summary("pt").should contain("ARA 5204")
    Ara5204.summary("es").should contain("ARA 5204")
  end

  it "has ideas in EN, PT and ES" do
    Ara5204::IDEAS.size.should eq(4)
    Ara5204::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5204.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5204::Task.new("a", true), Ara5204::Task.new("b")]
    Ara5204.tasks_done(tasks).should eq(1)
    guests = [Ara5204::Guest.new("Ana", 1, true), Ara5204::Guest.new("Bob", 2)]
    Ara5204.confirmed_count(guests).should eq(1)
    Ara5204.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5204.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5204::Moment.new("20:00", "toast"), Ara5204::Moment.new("19:00", "arrival")]
    Ara5204.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5204.search_ideas("", "en").size.should eq(4)
    Ara5204.privacy_note("en").should contain("device")
    Ara5204.privacy_note("pt").should contain("aparelho")
    Ara5204.privacy_note("es").should contain("dispositivo")
  end
end
