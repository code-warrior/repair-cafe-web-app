const { src, dest, watch, series, } = require(`gulp`),
    sass = require(`gulp-sass`)(require(`sass`)),
    browserSync = require(`browser-sync`),
    reload = browserSync.reload,
    PHP = require(`gulp-connect-php`),
    paths = {
        SCSS: `src/scss/**/*.scss`,
        CSS: `public/css`,
        PHP: `public/**/*.php`,
        PHP_INCLUDES: `includes/**/*.php`,
        TEMP_FOLDER: `temp`
    };

let CSSCompression = `expanded`,
    sourceMaps = false;

async function enableCSSCompression () {
    CSSCompression = `compressed`;
}

async function enableSassSourceMaps () {
    sourceMaps = true;
}

let compileCSS = () => {
    return src(paths.SCSS, { sourcemaps: sourceMaps })
        .pipe(sass.sync({
            style: CSSCompression,
            precision: 10
        }).on(`error`, sass.logError))
        .pipe(dest(paths.CSS, { sourcemaps: `.` }));
};

let serve = () => {
    PHP.server({
        base: `public`,
        hostname: `127.0.0.1`,
        port: 8000,
        keepalive: true
    }); browserSync({
        proxy: `127.0.0.1:8000`,
        notify: true,
        reloadDelay: 20
    });

    watch([paths.PHP, paths.PHP_INCLUDES]).on(`change`, reload);
    watch(paths.SCSS, compileCSS).on(`change`, reload);
};

let clean = async () => {
    const { deleteAsync } = await import(`del`);
    const foldersToDelete = await deleteAsync([paths.CSS, paths.TEMP_FOLDER]);

    console.log(`The following directories were deleted:`, foldersToDelete);
}

exports.compileCSS = compileCSS;
exports.clean = clean;

// Development track
exports.buildCSSForDev = compileCSS;
exports.serve = series(compileCSS, serve);

// Production track
exports.buildCSSForProd = series(
    enableSassSourceMaps,
    enableCSSCompression,
    compileCSS
);
