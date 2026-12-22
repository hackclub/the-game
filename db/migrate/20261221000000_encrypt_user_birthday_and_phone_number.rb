class EncryptUserBirthdayAndPhoneNumber < ActiveRecord::Migration[8.1]
  class MigrationUser < ApplicationRecord
    self.table_name = "users"
    attribute :birthday, :date
    encrypts :birthday
    encrypts :phone_number
  end

  def up
    change_column :users, :birthday, :text
    MigrationUser.reset_column_information
    MigrationUser.where.not(birthday: nil).or(MigrationUser.where.not(phone_number: nil)).find_each(&:encrypt)
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
