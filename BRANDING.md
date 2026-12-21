# JT 16 in athena-public

Operators need to get from the demo to conversations and back to a full list without losing their place. Public visitors should also know which example data is illustrative.

## What changed

Kept Athena’s logo and brought the public site and operator workspace onto the JT 16 day palette and local fonts. Marked the current admin page in the navigation, compacted the page and table controls, labeled the example as a sample and added **Clear filters** beside empty results.

## Keep it consistent

Keep the [interface styles](public/jt16/interface.css) after the [shared kit](public/jt16/components/jt16.css) and the compiled Rails styles. Use the logo for product identity, Circuit for short headings, and the existing status colors and words for review state.

Use the JT 16 1.1 stylesheet and local webfonts. Keep both IBM Plex license files with the fonts. Use JT Circuit for short labels, Plex Sans for legible reading and Plex Mono for IDs and time. Start at 28 px for desktop controls, 24 px for row actions and 36 px for touch. Let long labels wrap and keep focus visible.

## Check the main task

Run `bin/rails test test/requests/admin/interface_test.rb` in the test environment. Open the sample dashboard, follow Conversations, filter to no results, and use **Clear filters**. Check the active navigation item, keyboard outline and narrow layout. Check keyboard access, 320 × 568 and laptop width.
