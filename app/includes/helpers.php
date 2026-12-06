<?php

/**
 * Helper functions used to render content in a page without repetition.
 *
 * SPDX-FileCopyrightText: 2026 Repair Café Web App Contributors
 * SPDX-License-Identifier: AGPL-3.0-or-later
 *
 * PHP version 8
 *
 * @author  Roy Vanegas <roy.vanegas@gmail.com>
 * @license OSL-3.0 https://opensource.org/license/OSL-3.0
 * @link    https://github.com/code-warrior/repair-cafe-web-app
 */

/**
 * This function renders the <head> section of an HTML page, with content for <title>
 * and the <meta> element with a description
 *
 * @param string      $title       Keep this to no longer than 65 characters
 * @param string      $description Keep this to no longer than 160 characters
 * @param string|null $folderPath  Path to primary CSS file
 *
 * @return void
 */
function renderHeader(string $title,
    string $description,
    string | null $folderPath = null
) : void {
    $head = <<<HTML
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$title</title>
  <meta name="description" content="$description">
  <link rel="stylesheet" href="{$folderPath}css/style.css">
</head>
HTML;

    echo $head;
}
