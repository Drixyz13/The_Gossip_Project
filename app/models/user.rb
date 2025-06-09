class User < ApplicationRecord
  belongs_to :city
  has_many :gossips
  has_many :sent_messages, class_name: 'PrivateMessage', foreign_key: 'sender_id'
  has_many :recipient_joins, foreign_key: 'recipient_id'
  has_many :received_messages, through: :recipient_joins, source: :private_message
  has_many :comments
  has_many :likes


end
