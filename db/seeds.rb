# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
PostEditor.destroy_all
Post.destroy_all
Editor.destroy_all
User.destroy_all

puts "Seeding Users..."
u1 = User.create!(name: "abdelraman", email: "abdo@t.com", address: "cairo")
u2 = User.create!(name: "ali", email: "ali@t.com", address: "alex")

puts "Seeding Posts..."
p1 = Post.create!(title: "Day 4 Lab Guide", content: "Building manual M:M relationships.", creator: u1)
p2 = Post.create!(title: "Under the hood of Rails", content: "MVC architecture is powerful.", creator: u2)

puts "Seeding Editors..."
ed1 = Editor.create!(name: "Tech Editor Alpha")
ed2 = Editor.create!(name: "Senior Editor Beta")

puts "Connecting Many-to-Many relationship..."
p1.editors << [ed1, ed2]
p2.editors << [ed1]

puts "Successfully seeded: #{User.count} users, #{Post.count} posts, and #{Editor.count} editors!"