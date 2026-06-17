# frozen_string_literal: true

class CreateRubyMethods < ActiveRecord::Migration[8.0]
  def change
    create_table :ruby_method_storage___ruby_methods, id: :uuid do |t|
      t.string :name, null: false
      t.string :identifier, null: false
      t.string :ruby_method_type, null: false
      t.string :url, null: false
      t.text :description
      t.text :detail_html

      t.references :ruby_class, null: false, type: :uuid, foreign_key: { to_table: :ruby_method_storage___ruby_classes }

      t.timestamps
    end
  end
end
