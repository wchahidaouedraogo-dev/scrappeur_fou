require 'nokogiri'
require 'open-uri'

def deputy_scraper

  url = "https://www.nosdeputes.fr/deputes"

  page = Nokogiri::HTML(URI.open(url))

  deputies = page.xpath('//td/a')

  result = []

  deputies.each do |d|

    name = d.text.split(" ")

    result << {
      "first_name" => name[0],
      "last_name" => name[1],
      "email" => "N/A"
    }

  end

  return result

end