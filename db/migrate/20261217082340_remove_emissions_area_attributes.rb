class RemoveEmissionsAreaAttributes < ActiveRecord::Migration[7.0]
  # Keys to remove
  KEYS_TO_REMOVE = %w[
    energetic_emissions_other_ghg_agriculture
    energetic_emissions_other_ghg_buildings
    energetic_emissions_other_ghg_energy
    energetic_emissions_other_ghg_households
    energetic_emissions_other_ghg_industry
    energetic_emissions_other_ghg_transport
    indirect_emissions_co2
    non_energetic_emissions_co2_agriculture_manure
    non_energetic_emissions_co2_agriculture_soil_cultivation
    non_energetic_emissions_co2_chemical_industry
    non_energetic_emissions_co2_other_industry
    non_energetic_emissions_co2_waste_management
    non_energetic_emissions_other_ghg_agriculture_fermentation
    non_energetic_emissions_other_ghg_agriculture_manure
    non_energetic_emissions_other_ghg_agriculture_other
    non_energetic_emissions_other_ghg_agriculture_soil_cultivation
    non_energetic_emissions_other_ghg_chemical_industry
    non_energetic_emissions_other_ghg_other_industry
    non_energetic_emissions_other_ghg_waste_management
  ].freeze

  def self.up
    # First remove the DatasetEdits for the given keys
    DatasetEdit.where(key: KEYS_TO_REMOVE).in_batches.destroy_all

    # Then remove the commits that no longer have any DatasetEdits associated with them
    Commit.where.missing(:dataset_edits).in_batches.destroy_all
  end

  def self.down
    raise ActiveRecord::IrreversibleMigration
  end

end
