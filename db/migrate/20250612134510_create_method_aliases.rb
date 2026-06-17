# frozen_string_literal: true

class CreateMethodAliases < ActiveRecord::Migration[8.0]
  def change
    create_table :ruby_method_storage___method_aliases, id: :uuid do |t|
      t.references :ruby_method, type: :uuid, null: false, foreign_key: { to_table: :ruby_method_storage___ruby_methods }
      t.references :target_method, type: :uuid, null: false, foreign_key: { to_table: :ruby_method_storage___ruby_methods }
      t.string :alias_name, null: false
      t.timestamps
    end
  end
end
