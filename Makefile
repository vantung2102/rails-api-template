.PHONY: db-create db-migrate db-seed db-reset db-rollback db-dump db-restore logs shell console restart

DB_CONTAINER=rails-api-template-web-1
DB_BACKUP_FILE=db_backup.dump

# Create database if it doesn't exist
db-create:
	docker exec -it $(DB_CONTAINER) bin/rails db:create

# Run all pending migrations
db-migrate:
	docker exec -it $(DB_CONTAINER) bin/rails db:migrate

# Seed the database with initial data
db-seed:
	docker exec -it $(DB_CONTAINER) bin/rails db:seed

# Reset database (drop, create, migrate)
db-reset:
	docker exec -it $(DB_CONTAINER) bin/rails db:reset

# Rollback the last migration
db-rollback:
	docker exec -it $(DB_CONTAINER) bin/rails db:rollback STEP=1

# Dump database (backup)
db-dump:
	docker exec -it rails-api-template-postgres-1 pg_dump -U postgres -d your_database_name -F c -f /tmp/$(DB_BACKUP_FILE)
	docker cp rails-api-template-postgres-1:/tmp/$(DB_BACKUP_FILE) .

# Restore database from backup
db-restore:
	docker cp $(DB_BACKUP_FILE) rails-api-template-postgres-1:/tmp/$(DB_BACKUP_FILE)
	docker exec -it rails-api-template-postgres-1 pg_restore -U postgres -d your_database_name -F c /tmp/$(DB_BACKUP_FILE)

# View Rails logs
logs:
	docker logs -f $(DB_CONTAINER)

# Open a bash shell inside the Rails container
shell:
	docker exec -it $(DB_CONTAINER) /bin/bash

# Open a Rails console
console:
	docker exec -it $(DB_CONTAINER) bin/rails console

# Restart the Rails container
restart:
	docker restart $(DB_CONTAINER)
