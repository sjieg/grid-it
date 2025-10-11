# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:


## DB STRUCTURE PLAN

* Abilities
* Personel
* Personal has many abilities
* Restaurants
* Ability time slots
* Schedule have many ability time slots
* Ability time slow has one ability, one restaurant and a stand/end datetime


Entities:
Personel (staff members)
Ability (skills/roles, e.g., chef, waiter)
Restaurant
AbilityTimeSlot (when a specific ability is needed at a restaurant)
Schedule (a collection of time slots for a given period)
Shift (assigns a personel to an ability time slot)

Relationships:
Personel has many Abilities (many-to-many)
Restaurant has many Schedules
Schedule has many AbilityTimeSlots
AbilityTimeSlot belongs to one Ability, one Restaurant, has start/end datetime
Shift assigns a Personel to an AbilityTimeSlot

Tables:

staff (id, name, age, wage, score)
abilities (id, name)
staff_abilities (personel_id, ability_id) // join table
restaurants (id, name)
schedules (id, restaurant_id, start_date, end_date)
ability_time_slots (id, schedule_id, ability_id, ability_ratio restaurant_id, start_datetime, end_datetime)
shifts (id, ability_time_slot_id, personel_id)