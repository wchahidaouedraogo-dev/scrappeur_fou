require 'nokogiri'
require 'open-uri'

def crypto_scraper

  url = "https://coinmarketcap.com/all/views/all/"
  page = Nokogiri::HTML(URI.open(url))

  crypto_names = page.xpath('//td[3]/div')
  crypto_prices = page.xpath('//td[5]/div/span')

  result = []

  crypto_names.each_with_index do |name, index|

    crypto = name.text
    price = crypto_prices[index].text.gsub("$","").gsub(",","").to_f

    result << { crypto => price }

    puts "Scraping #{crypto}"

  end

  return result

end