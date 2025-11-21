class CreateLessons < ActiveRecord::Migration[8.1]
  def change
    create_table :lessons do |t|
      t.string :subject
      t.string :video_url
      t.text :report
      t.text :analysis
      t.references :course, null: false, foreign_key: true

      t.timestamps
    end
  end
end
