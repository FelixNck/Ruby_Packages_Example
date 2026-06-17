# frozen_string_literal: true

class CreateCallExamples < ActiveRecord::Migration[8.0]
  def change
    create_table :ruby_method_storage___call_examples, id: :uuid do |t|
      t.references :ruby_method, type: :uuid, null: false, foreign_key: { to_table: :ruby_method_storage___ruby_methods }
      t.string :example_text
      t.timestamps
    end
  end
end
