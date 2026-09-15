<?php

$conn_string = "host=localhost port=5432 dbname=tvc user=postgres password=okoklj";

// Attempt to establish a connection
$dbconn = pg_connect($conn_string);

// Check if the connection was successful
if (!$dbconn) {
    die("Could not connect to the database: " . pg_last_error());
}


?>