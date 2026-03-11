#!/bin/sh

# Run migrations and start server
echo "Running database migrations..."
npx medusa db:migrate

if [ ! -f "/server/.seeded" ]; then
    echo "First time setup: Seeding basic data (Regions, Currencies)..."
    npm run seed || echo "Seed failed, but continuing..."
    
    # สร้างไฟล์ทิ้งไว้เป็นสัญลักษณ์ว่า "ทำแล้วนะ"
    touch /server/.seeded
    echo "Seed completed and marker file created."
else
    echo "Database already seeded, skipping..."
fi

echo "Starting Medusa development server..."
npm run dev