require_relative '../lib/dark_trader'

describe "crypto scraper" do

  it "returns an array" do
    expect(crypto_scraper).to be_a(Array)
  end

  it "is not empty" do
    expect(crypto_scraper.length).to be > 10
  end

end