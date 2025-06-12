class User < ApplicationRecord
  belongs_to :city

has_secure_password

  has_many :gossips, dependent: :destroy

  has_many :sent_messages, class_name: 'PrivateMessage', foreign_key: 'sender_id', dependent: :destroy

  has_many :recipient_joins, foreign_key: 'recipient_id', dependent: :destroy

  has_many :received_messages, through: :recipient_joins, source: :private_message, dependent: :destroy

  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy


end
