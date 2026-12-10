class RetirementDatasets < ActiveRecord::Migration[7.0]

  # geo_ids of all datasets that are retired
  GEO_IDS = %w[
    SG
    BEGM35013
    BEGM13040
    VUNH5
    RGPV2501
    RGPV2901
    RGPV2902
    RGPV2903
    RGPV2904
  ].freeze

  def up
    puts "Number of datasets to be destroyed: #{GEO_IDS.size}."

    deleted = Dataset.where(geo_id: GEO_IDS).destroy_all
    save_deleted_datasets(deleted.to_json)

    puts "Destroyed #{deleted.count} datasets in total."
  end

  # Functionality for rollback purposes where removed data is restored to the
  # deleted datasets
  def down
    return unless deleted_datasets.any?

    deleted_datasets.each { |attrs| Dataset.create!(attrs.symbolize_keys) }
  end

  private

  def save_deleted_datasets(deleted_datasets)
    File.write(Rails.root.join('tmp', 'deleted_datasets.json'), deleted_datasets)
  end

  def deleted_datasets
    @deleted_datasets ||= JSON.parse(File.read(Rails.root.join('tmp', 'deleted_datasets.json')))
  end
end
