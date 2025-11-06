# frozen_string_literal: true

require 'faker'
require 'json'
require 'rest-client'

# 1. Limpar o db para evitar duplicatas
Restaurant.destroy_all

# 2. Cria as instâncias

mequi = Restaurant.new(name: 'Méqui 1000', address: 'Av. Paulista, 1000', rating: 2)
mequi.save! # a exclamação vai levantar um erro na hora de salvar

tour_d_argent = Restaurant.new(name: "La Tour d'Argent")
tour_d_argent.save!

chez_gladines = Restaurant.new(name: 'Chez Gladines')
chez_gladines.save!

100.times do
  restaurant = Restaurant.new(name: Faker::Restaurant.name, address: Faker::Address.full_address, rating: rand(1..5))
  restaurant.save!
end

# url = 'https://api.github.com/users/lewagon/repos'
# response = RestClient.get(url)
# repos = JSON.parse(response)

# repos.each do |repo|
#   restaurant = Restaurant.new(name: repo['name'], address: repo['html_url'])
#   restaurant.save!
# end

# 3. Sinalizar o fim
puts 'Seeds done!'
