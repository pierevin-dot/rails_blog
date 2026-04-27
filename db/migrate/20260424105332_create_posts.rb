class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.string :title    # creates a text column for the post title
      t.text :body       # creates a long text column for the post content

      t.timestamps       # automatically adds created_at and updated_at columns
    end
  end
end