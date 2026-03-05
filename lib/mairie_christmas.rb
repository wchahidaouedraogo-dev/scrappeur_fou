require 'nokogiri'
require 'open-uri'

def get_townhall_email(url)

  page = Nokogiri::HTML(URI.open(url))

  email = page.xpath('//section[2]//table//tr[4]/td[2]').text

  return email

end


def get_townhall_urls

  url = "https://www.annuaire-des-mairies.com/val-d-oise.html"

  page = Nokogiri::HTML(URI.open(url))

  towns = page.xpath('//a[@class="lientxt"]')

  urls = []

  towns.each do |town|

    city = town.text
    link = "https://www.annuaire-des-mairies.com" + town['href'][1..]

    urls << { city => link }

  end

  return urls

end