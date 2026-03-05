require_relative '../lib/mairie_christmas'

describe "mairie scraper" do

  it "returns an email" do

    email = get_townhall_email("https://www.annuaire-des-mairies.com/95/avernes.html")

    expect(email).to include("@")

  end

end