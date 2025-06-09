class CreateRecipientJoins < ActiveRecord::Migration[8.0]
  def change
    create_table :recipient_joins do |t|
      t.references :private_message, foreign_key: true
      t.references :recipient, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end