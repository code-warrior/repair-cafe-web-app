const { src, dest, watch, series, } = require(`gulp`),
    sass = require(`gulp-sass`)(require(`sass`)),
    browserSync = require(`browser-sync`),
    reload = browserSync.reload,
    CSSCompressor = require(`gulp-clean-css`),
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

let compressCSS = () => {
    return src(`${paths.CSS}/*.css`)
        .pipe(CSSCompressor())
        .pipe(dest(paths.CSS));
};

exports.compileCSS = compileCSS;
exports.compressCSS = compressCSS;
