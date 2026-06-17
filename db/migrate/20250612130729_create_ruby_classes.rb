# frozen_string_literal: true

class CreateRubyClasses < ActiveRecord::Migration[8.0]
  def change
    create_table :ruby_method_storage___ruby_classes, id: :uuid do |t|
      t.string :name, null: false
      t.string :ruby_class_type, null: false
      t.string :url, null: false
      t.timestamps
    end
  end
end
