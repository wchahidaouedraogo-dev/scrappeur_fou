require_relative '../lib/cher_depute'

describe "deputy_scraper method" do

  it "returns an array" do
    expect(deputy_scraper).to be_a(Array)
  end

  it "returns hashes with correct keys" do
    result = deputy_scraper
    first_deputy = result.first

    expect(first_deputy).to be_a(Hash)
    expect(first_deputy).to have_key("first_name")
    expect(first_deputy).to have_key("last_name")
    expect(first_deputy).to have_key("email")
  end

end