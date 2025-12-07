data "cloudflare_zone" "main" {
  name = "itopskishan.com"
}

resource "cloudflare_record" "apex_to_www" {
  zone_id = data.cloudflare_zone.main.id
  name    = "@"
  type    = "CNAME"
  content = "www.itopskishan.com"  # ← Changed from 'value' to 'content'
  proxied = true
  ttl     = 1
}
