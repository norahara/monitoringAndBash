#!/bin/bash


rand_ip() {
  echo "$((RANDOM%256)).$((RANDOM%256)).$((RANDOM%256)).$((RANDOM%256))"
}


rand_code() {
  codes=(200 201 400 401 403 404 500 501 502 503)
  echo "${codes[RANDOM % ${#codes[@]}]}"
}


rand_method() {
  methods=(GET POST PUT PATCH DELETE)
  echo "${methods[RANDOM % ${#methods[@]}]}"
}


rand_agent() {
  agents=(
    "Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)"
    "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"
    "Opera/9.80 (Windows NT 6.1; WOW64) Presto/2.12.388"
    "Safari/537.36"
    "MSIE 10.0; Windows NT 6.2"
    "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"
    "curl/7.68.0"
    "Wget/1.20.3 (linux-gnu)"
  )
  echo "${agents[RANDOM % ${#agents[@]}]}"
}


rand_url() {
  paths=("/" "/api/v1/resource" "/login" "/dashboard" "/products" "/images/logo.png")
  echo "${paths[RANDOM % ${#paths[@]}]}"
}
