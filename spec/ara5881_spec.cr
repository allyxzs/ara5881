require "spec"
require "../src/ara5881"

describe Ara5881 do
  it "identifies itself in three languages" do
    Ara5881.summary("en").should contain("ARA 5881")
    Ara5881.summary("pt").should contain("ARA 5881")
    Ara5881.summary("es").should contain("ARA 5881")
    Ara5881::FUNC["en"].empty?.should be_false
    Ara5881::FUNC["pt"].empty?.should be_false
    Ara5881::FUNC["es"].empty?.should be_false
  end

  it "has ideas in EN, PT and ES" do
    Ara5881::IDEAS.size.should eq(4)
    Ara5881::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and records" do
    Ara5881.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5881::Task.new("a", true), Ara5881::Task.new("b")]
    Ara5881.tasks_done(tasks).should eq(1)
    records = [Ara5881::Record.new("Orion", 1, true), Ara5881::Record.new("Crux", 2)]
    Ara5881.checked_count(records).should eq(1)
    Ara5881.records_in_group(records, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 28)
    Ara5881.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5881::Moment.new("23:00", "milky way"), Ara5881::Moment.new("21:00", "start")]
    Ara5881.sorted_moments(moments).first.note.should eq("start")
  end

  it "does night-sky math" do
    Ara5881.moon_illumination(0.0).should eq(0.0)
    Ara5881.moon_illumination(14.765).should be_close(100.0, 0.2)
    Ara5881.magnification(1200.0, 25.0).should eq(48.0)
    Ara5881.exit_pupil(200.0, 50.0).should eq(4.0)
    Ara5881.exposure_seconds(25.0).should eq(20.0)
    Ara5881.shadow_length(1.0, 45.0).should eq(1.0)
    Ara5881.expected_meteors(2.0, 60.0, 0.5).should eq(60.0)
    Ara5881.bortle_label(1, "en").empty?.should be_false
    Ara5881.bortle_label(9, "pt").empty?.should be_false
  end

  it "states safety and privacy in three languages" do
    Ara5881.safety_note("en").should contain("certified")
    Ara5881.safety_note("pt").should contain("certificado")
    Ara5881.safety_note("es").should contain("certificado")
    Ara5881.privacy_note("en").should contain("device")
    Ara5881.privacy_note("pt").should contain("aparelho")
    Ara5881.privacy_note("es").should contain("dispositivo")
    Ara5881.search_ideas("", "en").size.should eq(4)
  end
end
