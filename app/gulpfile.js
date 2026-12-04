const { src, dest, watch, series, } = require(`gulp`),
    sass = require(`gulp-sass`)(require(`sass`)),
    browserSync = require(`browser-sync`),
    reload = browserSync.reload,
    PHP = require(`gulp-connect-php`),
    paths = {
        SCSS: `src/scss/**/*.scss`,
        PHP: `public/**/*.php`,
        TEMP_FOLDER: `temp`,
        CSS: `public/css`
    };

let CSSCompression = `expanded`,
    sourceMaps = false;

async function setCSSStyleToCompressed () {
    CSSCompression = `compressed`;
}

async function setSassSourceMaps () {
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

    watch(paths.PHP).on(`change`, reload);
    watch(paths.SCSS, compileCSS).on(`change`, reload);
};

exports.compileCSS = compileCSS;

// Development track
exports.buildCSSForDev = compileCSS;
exports.serve = series(compileCSS, serve);

// Production track
exports.buildCSSForProd = series(
    setSassSourceMaps,
    compileCSS,
    setCSSStyleToCompressed,
);
