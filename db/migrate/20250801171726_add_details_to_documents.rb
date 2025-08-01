class AddDetailsToDocuments < ActiveRecord::Migration[8.0]
  def change
    add_column :documents, :start_project, :date
    add_column :documents, :finished_project, :date
  end
end
