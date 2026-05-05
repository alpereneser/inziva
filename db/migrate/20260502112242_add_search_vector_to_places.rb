class AddSearchVectorToPlaces < ActiveRecord::Migration[8.1]
  def up
    execute <<-SQL
      ALTER TABLE places ADD COLUMN search_vector tsvector;
      CREATE INDEX index_places_on_search_vector ON places USING gin(search_vector);

      CREATE OR REPLACE FUNCTION places_search_trigger() RETURNS trigger AS $$
      BEGIN
        NEW.search_vector :=
          setweight(to_tsvector('simple', coalesce(NEW.name, '')), 'A') ||
          setweight(to_tsvector('simple', coalesce(NEW.district, '')), 'B') ||
          setweight(to_tsvector('simple', coalesce(NEW.description, '')), 'C') ||
          setweight(to_tsvector('simple', coalesce(NEW.architect, '')), 'B');
        RETURN NEW;
      END;
      $$ LANGUAGE plpgsql;

      CREATE TRIGGER places_search_update
        BEFORE INSERT OR UPDATE ON places
        FOR EACH ROW EXECUTE FUNCTION places_search_trigger();

      UPDATE places SET search_vector =
        setweight(to_tsvector('simple', coalesce(name, '')), 'A') ||
        setweight(to_tsvector('simple', coalesce(district, '')), 'B') ||
        setweight(to_tsvector('simple', coalesce(description, '')), 'C') ||
        setweight(to_tsvector('simple', coalesce(architect, '')), 'B');
    SQL
  end

  def down
    execute <<-SQL
      DROP TRIGGER IF EXISTS places_search_update ON places;
      DROP FUNCTION IF EXISTS places_search_trigger();
      DROP INDEX IF EXISTS index_places_on_search_vector;
      ALTER TABLE places DROP COLUMN IF EXISTS search_vector;
    SQL
  end
end
