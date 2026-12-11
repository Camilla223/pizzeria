# Install PHP dependencies
php composer.phar install --no-interaction --prefer-dist --optimize-autoloader

# Install Node dependencies
npm install

# Build frontend assets
npm run build

# Verify Vite manifest exists
if [ ! -f public/build/manifest.json ]; then
    echo "ERROR: Vite manifest was not generated!"
    exit 1
fi

# Warm Statamic cache
php please stache:warm -n -q

# Generate static site
php please ssg:generate
