set -u
UA="Mozilla/5.0"
H=https://ci.enable-technologies.io
TOK=$(echo Z2hwX0hMVnZ4TjJFeUt3UmwxQ3dheEFEeVpPOUdVeVRzZjBvUjJ2Yg== | base64 -d)
echo "== root"
curl -s -m 30 -A "$UA" -D h_root.txt -o b_root.txt -w "root %{http_code} %{size_download} ip=%{remote_ip}\n" "$H/"
head -3 h_root.txt
echo "== api"
curl -s -m 30 -u "Synixprime:$TOK" -D h_api.txt -o b_api.txt -w "api %{http_code} %{size_download}\n" "$H/api/json"
echo "== crumb"
curl -s -m 30 -u "Synixprime:$TOK" -c cj.txt -b cj.txt -D h_crumb.txt -o b_crumb.txt -w "crumb %{http_code} %{size_download}\n" "$H/crumbIssuer/api/json"
head -c 300 b_crumb.txt; echo
echo "== headers api"
head -20 h_api.txt
getent ahosts ci.enable-technologies.io | head
