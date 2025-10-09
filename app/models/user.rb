class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # --- ASOCIACIONES ---
  has_many :enrollments, dependent: :destroy
  has_many :programs, through: :enrollments
end
