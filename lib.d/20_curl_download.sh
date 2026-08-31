# shellcheck shell=bash

curl_download() {
  curl --silent --show-error --location --fail "${@}"
}
