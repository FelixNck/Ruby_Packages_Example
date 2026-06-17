# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_06_12_134510) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "pgcrypto"

  create_table "event_store_events", force: :cascade do |t|
    t.uuid "event_id", null: false
    t.string "event_type", null: false
    t.jsonb "metadata"
    t.jsonb "data", null: false
    t.datetime "created_at", null: false
    t.datetime "valid_at"
    t.index ["created_at"], name: "index_event_store_events_on_created_at"
    t.index ["event_id"], name: "index_event_store_events_on_event_id", unique: true
    t.index ["event_type"], name: "index_event_store_events_on_event_type"
    t.index ["valid_at"], name: "index_event_store_events_on_valid_at"
  end

  create_table "event_store_events_in_streams", force: :cascade do |t|
    t.string "stream", null: false
    t.integer "position"
    t.uuid "event_id", null: false
    t.datetime "created_at", null: false
    t.index ["created_at"], name: "index_event_store_events_in_streams_on_created_at"
    t.index ["event_id"], name: "index_event_store_events_in_streams_on_event_id"
    t.index ["stream", "event_id"], name: "index_event_store_events_in_streams_on_stream_and_event_id", unique: true
    t.index ["stream", "position"], name: "index_event_store_events_in_streams_on_stream_and_position", unique: true
  end

  create_table "ruby_method_storage___call_examples", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "ruby_method_id", null: false
    t.string "example_text"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ruby_method_id"], name: "index_ruby_method_storage___call_examples_on_ruby_method_id"
  end

  create_table "ruby_method_storage___method_aliases", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "ruby_method_id", null: false
    t.uuid "target_method_id", null: false
    t.string "alias_name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ruby_method_id"], name: "index_ruby_method_storage___method_aliases_on_ruby_method_id"
    t.index ["target_method_id"], name: "index_ruby_method_storage___method_aliases_on_target_method_id"
  end

  create_table "ruby_method_storage___ruby_classes", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name", null: false
    t.string "ruby_class_type", null: false
    t.string "url", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "ruby_method_storage___ruby_methods", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name", null: false
    t.string "identifier", null: false
    t.string "ruby_method_type", null: false
    t.string "url", null: false
    t.text "description"
    t.text "detail_html"
    t.uuid "ruby_class_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ruby_class_id"], name: "index_ruby_method_storage___ruby_methods_on_ruby_class_id"
  end

  add_foreign_key "event_store_events_in_streams", "event_store_events", column: "event_id", primary_key: "event_id"
  add_foreign_key "ruby_method_storage___call_examples", "ruby_method_storage___ruby_methods", column: "ruby_method_id"
  add_foreign_key "ruby_method_storage___method_aliases", "ruby_method_storage___ruby_methods", column: "ruby_method_id"
  add_foreign_key "ruby_method_storage___method_aliases", "ruby_method_storage___ruby_methods", column: "target_method_id"
  add_foreign_key "ruby_method_storage___ruby_methods", "ruby_method_storage___ruby_classes", column: "ruby_class_id"
end
