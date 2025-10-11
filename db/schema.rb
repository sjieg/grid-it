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

ActiveRecord::Schema[8.1].define(version: 2025_10_11_201635) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "abilities", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_abilities_on_name", unique: true
  end

  create_table "ability_time_slots", force: :cascade do |t|
    t.bigint "ability_id", null: false
    t.decimal "ability_ratio", precision: 3, scale: 2, default: "1.0", null: false
    t.datetime "created_at", null: false
    t.datetime "end_datetime", null: false
    t.bigint "schedule_id", null: false
    t.datetime "start_datetime", null: false
    t.datetime "updated_at", null: false
    t.index ["ability_id"], name: "index_ability_time_slots_on_ability_id"
    t.index ["end_datetime"], name: "index_ability_time_slots_on_end_datetime"
    t.index ["schedule_id", "ability_id", "start_datetime"], name: "index_ability_time_slots_on_schedule_ability_start"
    t.index ["schedule_id"], name: "index_ability_time_slots_on_schedule_id"
    t.index ["start_datetime"], name: "index_ability_time_slots_on_start_datetime"
  end

  create_table "employee_abilities", force: :cascade do |t|
    t.bigint "ability_id", null: false
    t.datetime "created_at", null: false
    t.bigint "employee_id", null: false
    t.datetime "updated_at", null: false
    t.index ["ability_id"], name: "index_employee_abilities_on_ability_id"
    t.index ["employee_id", "ability_id"], name: "index_employee_abilities_on_employee_id_and_ability_id", unique: true
    t.index ["employee_id"], name: "index_employee_abilities_on_employee_id"
  end

  create_table "employees", force: :cascade do |t|
    t.integer "age"
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.decimal "score", precision: 5, scale: 2
    t.datetime "updated_at", null: false
    t.decimal "wage", precision: 10, scale: 2
    t.index ["name"], name: "index_employees_on_name"
  end

  create_table "restaurants", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_restaurants_on_name"
  end

  create_table "schedules", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "end_date", null: false
    t.bigint "restaurant_id", null: false
    t.date "start_date", null: false
    t.datetime "updated_at", null: false
    t.index ["restaurant_id", "start_date", "end_date"], name: "index_schedules_on_restaurant_id_and_start_date_and_end_date"
    t.index ["restaurant_id"], name: "index_schedules_on_restaurant_id"
  end

  create_table "shifts", force: :cascade do |t|
    t.bigint "ability_time_slot_id", null: false
    t.datetime "created_at", null: false
    t.bigint "employee_id", null: false
    t.datetime "updated_at", null: false
    t.index ["ability_time_slot_id", "employee_id"], name: "index_shifts_on_ability_time_slot_id_and_employee_id", unique: true
    t.index ["ability_time_slot_id"], name: "index_shifts_on_ability_time_slot_id"
    t.index ["employee_id"], name: "index_shifts_on_employee_id"
  end

  add_foreign_key "ability_time_slots", "abilities"
  add_foreign_key "ability_time_slots", "schedules"
  add_foreign_key "employee_abilities", "abilities"
  add_foreign_key "employee_abilities", "employees"
  add_foreign_key "schedules", "restaurants"
  add_foreign_key "shifts", "ability_time_slots"
  add_foreign_key "shifts", "employees"
end
