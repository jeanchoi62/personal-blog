<?php
require_once __DIR__ . '/lib/HTMLPurifier.auto.php';

function purify_html(string $dirty): string {
    $config = HTMLPurifier_Config::createDefault();
    $config->set('Cache.DefinitionImpl', null);
    $config->set('HTML.Allowed',
        'p,br,strong,em,del,ul,ol,li,hr,h2,h3,h4,blockquote,code,pre,' .
        'a[href|title],img[src|alt|width|height|class]');
    $config->set('URI.AllowedSchemes', ['http' => true, 'https' => true, 'mailto' => true]);
    return (new HTMLPurifier($config))->purify($dirty);
}