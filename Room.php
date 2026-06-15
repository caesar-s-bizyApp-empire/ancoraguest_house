<?php
// ============================================================
//  models/Room.php — All database queries for rooms
// ============================================================

require_once __DIR__ . '/../config/db.php';

/**
 * Fetch all available rooms, ordered by price ascending.
 *
 * @return array<int, array<string, mixed>>
 */
function get_all_rooms(): array {
    $pdo  = get_db();
    $stmt = $pdo->prepare(
        'SELECT id, name, slug, price, image_url, badge, description, features
         FROM   rooms
         WHERE  is_available = 1
         ORDER  BY price ASC'
    );
    $stmt->execute();
    $rows = $stmt->fetchAll();

    // Decode JSON features into a PHP array on each row
    foreach ($rows as &$row) {
        $row['features'] = json_decode($row['features'], true) ?? [];
    }
    unset($row);

    return $rows;
}

/**
 * Fetch a single room by its URL slug.
 *
 * @param  string $slug
 * @return array<string, mixed>|null  null when not found
 */
function get_room_by_slug(string $slug): ?array {
    $pdo  = get_db();
    $stmt = $pdo->prepare(
        'SELECT id, name, slug, price, image_url, badge, description, features
         FROM   rooms
         WHERE  slug = :slug AND is_available = 1
         LIMIT  1'
    );
    $stmt->execute([':slug' => $slug]);
    $row = $stmt->fetch();

    if (!$row) {
        return null;
    }

    $row['features'] = json_decode($row['features'], true) ?? [];
    return $row;
}
