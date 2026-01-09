class ChangeAndarTypeInAndares < ActiveRecord::Migration[8.1]
  def change
    change_column :andars, :numero, 'integer USING numero::integer'
  end
end
