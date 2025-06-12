# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "🌪️ Nettoyage de la base..."
Like.destroy_all
Comment.destroy_all
RecipientJoin.destroy_all
PrivateMessage.destroy_all
TagGossip.destroy_all
Tag.destroy_all
Gossip.destroy_all
User.destroy_all
City.destroy_all
puts "🏙️ Création des villes..."
10.times do
  City.create!(
    name: Faker::Address.city,
    zip_code: Faker::Address.zip_code
  )
end
puts "👤 Création des utilisateurs..."
10.times do
  User.create!(
    first_name: Faker::Name.first_name,
    last_name:  Faker::Name.last_name,
    description: Faker::Lorem.sentence,
    email: Faker::Internet.email,
    age: rand(18..65),
    city: City.all.sample,
     password: pwd,
    password_confirmation: pwd
  )
end
puts "📝 Création des gossips..."
20.times do
    Gossip.create!(
    title: Faker::Book.title.truncate(14, omission: ''),
    content: Faker::Lorem.paragraph,
    user: User.all.sample
  )
end
puts "🏷️ Création des tags..."
10.times do
  Tag.create!(title: "##{Faker::Book.genre}")
end

puts "📎 Assignation des tags aux gossips..."
Gossip.all.each do |gossip|
  rand(1..3).times do
    TagGossip.create!(
      gossip: gossip,
      tag: Tag.all.sample
    )
  end
end
puts "✉️ Création des messages privés..."
5.times do
  sender = User.all.sample
  recipients = User.where.not(id: sender.id).sample(2)
  pm = PrivateMessage.create!(
    content: Faker::Quote.matz,
    sender: sender
  )
  recipients.each do |recipient|
    RecipientJoin.create!(
      private_message: pm,
      recipient: recipient
    )
  end
end
puts "💬 Création des commentaires..."
20.times do
  Comment.create!(
    content: Faker::TvShows::RickAndMorty.quote,
    user: User.all.sample,
    gossip: Gossip.all.sample
  )
end
puts "❤️ Création des likes..."
20.times do
  user = User.all.sample
  likeable = (Gossip.all + Comment.all).sample
  Like.create!(
    user: user,
    likeable: likeable
    
  )
end
puts "👤 Création des utilisateurs..."

User.create!(
  first_name: "anonymous",
  last_name: "bot",
  email: "anon@gossip.com",
  age: 99,
  city: City.all.sample,
  password: "foobar",               # <- mot de passe en clair
  password_confirmation: "foobar"   # <- confirmation si jamais tu as une validation
)

puts "✅ Utilisateur créé avec succès"
