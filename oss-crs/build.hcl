group "default" {
    targets = ["patcher-base"]
}

target "patcher-base" {
    dockerfile = "oss-crs/docker-compose/patcher.Dockerfile"
    context    = "."
    tags       = ["crs-voyager-code-patcher:\latest"]
}