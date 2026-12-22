resource "ngrok_cloud_endpoint" "app" {
  url = "https://film-yoyo-unfreeze.ngrok-free.dev"

  traffic_policy = jsonencode({
    on_http_request = [{
      actions = [{
        type   = "custom-response"
        config = { status_code = 200, content = "This is the URL for the webhook for https://github.com/AndresCabralTB/Jenkins_AWS_Proyect" }
      }]
    }]
  })
}
