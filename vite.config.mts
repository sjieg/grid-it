import { defineConfig } from 'vite';
import ViteRails from 'vite-plugin-rails';
import ViteRestart from 'vite-plugin-restart';

export default defineConfig({
    build: { emptyOutDir: true },
    clearScreen: false,
    css: {
        devSourcemap: true, // this one
    },
    resolve: {
        alias: {
            // Example of aliasing a package to a different path
            // "~bootstrap": "node_modules/bootstrap",
        }
    },
    plugins: [
        ViteRails({
            fullReload: {
                // Automatically reload the page when these files change
                additionalPaths: [
                    'config/routes.rb',
                    'app/views/**/*',
                    'app/helpers/**/*',
                    'app/components/**/*',
                    'config/locales/**/*'
                ],
                delay: 300
            }
        }),
        ViteRestart({
            restart: ['vite.config.[jt]s']
        })
    ]
});
