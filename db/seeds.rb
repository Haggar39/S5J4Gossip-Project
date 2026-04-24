require 'faker'

City.destroy_all
User.destroy_all
Gossip.destroy_all
Tag.destroy_all

10.times do
  City.create!(
    name: Faker::Address.city,
    zip_code: Faker::Address.zip_code
  )
end

cities = City.all

10.times do
  User.create!(
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    email: Faker::Internet.email,
    age: rand(18..60),
    description: Faker::Lorem.sentence,
    city: cities.sample
  )
end

users = User.all

20.times do
  Gossip.create!(
    title: Faker::Lorem.word,
    content: Faker::Lorem.sentence,
    user: users.sample
  )
end

10.times do
  Tag.create!(title: Faker::Lorem.word)
end

Gossip.all.each do |gossip|
  gossip.tags << Tag.all.sample(2)
end