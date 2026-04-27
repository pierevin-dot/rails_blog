class Post < ApplicationRecord
  # ApplicationRecord connects this class to the database
  # Rails automatically maps this to a "posts" table
  # The title and body columns are accessible as attributes: post.title, post.body
end