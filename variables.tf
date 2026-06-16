variable "gemini_api_key" {
  description = "Gemini API key injected into the backend Flask application's existing .env file."
  type        = string
  sensitive   = true
}