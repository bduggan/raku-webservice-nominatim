#!raku

# Test encoding special chars
use WebService::Nominatim 'n';

my @places =
  'M&T Bank Stadium',
  'Texas A&M University',
  'H&M, Stockholm',
  'Pier #1, San Francisco',
  'Canal+, Issy-les-Moulineaux',
  { amenity => 'M&T Bank Stadium', city => 'Baltimore' };

for @places -> $place {
  say "$place.gist() → ", n.search($place).first.<name lat lon>;
  sleep 1; # the public server allows one request per second
}
